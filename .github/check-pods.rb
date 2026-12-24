# Exercise a real tagged Git download, including the prepare_command skipped by :path.
require 'fileutils'
require 'json'
require 'tmpdir'
require 'xcodeproj'

def run(*args)
  system(*args, exception: true)
end

def host
  project = Xcodeproj::Project.new('Host.xcodeproj')
  app = project.new_target(:application, 'Host', :ios, '16.0')
  app.build_configurations.each do |config|
    config.build_settings.merge!(
      'SWIFT_VERSION' => '5.0',
      'PRODUCT_BUNDLE_IDENTIFIER' => 'com.moyoung.test.podhost',
      'GENERATE_INFOPLIST_FILE' => 'YES',
      'ENABLE_USER_SCRIPT_SANDBOXING' => 'YES'
    )
  end
  File.write('App.swift', <<~SWIFT)
    import UIKit
    import CRPSmartBand

    @main class App: UIResponder, UIApplicationDelegate {
        func application(_ app: UIApplication, didFinishLaunchingWithOptions options: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
            print(CRPSmartBandSDK.self)
            return true
        }
    }
  SWIFT
  app.add_file_references([project.main_group.new_file('App.swift')])
  project.save
  project.recreate_user_schemes
end

def check_app(app, simulator)
  slice = simulator ? 'ios-arm64_x86_64-simulator' : 'ios-arm64'
  manifest = 'CRPSmartBand.framework/PrivacyInfo.xcprivacy'
  source = "repo/sdk/CRPSmartBand.xcframework/#{slice}/#{manifest}"
  embedded_manifest = "#{app}/Frameworks/#{manifest}"
  unless File.file?(embedded_manifest) && Xcodeproj::Plist.read_from_path(embedded_manifest) == Xcodeproj::Plist.read_from_path(source)
    abort "Missing or changed privacy manifest in #{app}"
  end
  names = %w[CRPSmartBand JLBmpConvertKit JLLogHelper RTKLEFoundation RTKOTASDK SpeexKit]
  embedded = Dir.glob("#{app}/Frameworks/*.framework").map { |f| File.basename(f, '.framework') }
  abort "Unexpected embedded frameworks: #{embedded}" unless embedded.sort == names
  names.each do |name|
    binary = "#{app}/Frameworks/#{name}.framework/#{name}"
    info = IO.popen(['xcrun', 'vtool', '-arch', 'arm64', '-show-build', binary], &:read)
    expected = simulator ? /platform IOSSIMULATOR/ : /platform IOS\b|LC_VERSION_MIN_IPHONEOS/
    abort "Wrong platform: #{name}" unless info.match?(expected)
  end
  paths = IO.popen(['xcrun', 'otool', '-arch', 'arm64', '-l', "#{app}/Host"], &:read)
  if simulator
    run 'xcrun', 'lipo', "#{app}/Host", '-verify_arch', 'arm64', 'x86_64'
    stub = 'Pods/CRPSmartBand/OTA/iphonesimulator'
    abort 'Missing OTA simulator runtime' unless paths.include?(stub) && File.file?("#{stub}/OTAFramework.framework/OTAFramework")
  else
    abort 'Local Pods runpath in archive' if paths.include?('/Pods/')
  end
end

ENV['COCOAPODS_DISABLE_STATS'] = 'true'
version = JSON.parse(File.read('docs/versions.json')).fetch('latest')
tag = "v#{version}"
Dir.mktmpdir('watch-pods-') do |tmp|
  repo = File.join(tmp, 'repo')
  Dir.mkdir(repo)
  FileUtils.cp_r(%w[.gitattributes LICENSE THIRD_PARTY_NOTICES.txt CRPSmartBand.podspec sdk], repo)
  Dir.chdir(repo) do
    run 'git', 'init', '-q'
    run 'git', 'add', '.'
    run 'git', '-c', 'user.name=Test', '-c', 'user.email=test@example.invalid', '-c', 'commit.gpgSign=false', 'commit', '-qm', tag
    run 'git', '-c', 'tag.gpgSign=false', 'tag', tag
  end

  Dir.chdir(tmp) do
    host
    File.write('Podfile', <<~PODS)
      platform :ios, '16.0'
      target 'Host' do
        pod 'CRPSmartBand', :git => 'file://#{repo}', :tag => '#{tag}'
      end
    PODS
    run 'pod', 'install', '--no-repo-update'
    abort 'Incorrect Pod version' unless File.read('Podfile.lock').include?("CRPSmartBand (#{version})")
    build = %w[xcodebuild -quiet -workspace Host.xcworkspace -scheme Host -derivedDataPath Build COMPILER_INDEX_STORE_ENABLE=NO]
    run(*build, '-configuration', 'Debug', '-destination', 'generic/platform=iOS Simulator', 'ONLY_ACTIVE_ARCH=NO', 'build')
    check_app('Build/Build/Products/Debug-iphonesimulator/Host.app', true)
    run(*build, '-configuration', 'Release', '-destination', 'generic/platform=iOS',
        '-archivePath', 'Host.xcarchive', 'CODE_SIGNING_ALLOWED=NO', 'archive')
    check_app('Host.xcarchive/Products/Applications/Host.app', false)
  end
end
puts "Verified CocoaPods integration for #{tag}"
