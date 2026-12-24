Pod::Spec.new do |s|
  s.name = 'CRPSmartBand'
  s.version = '3.20.0'
  s.summary = 'Bluetooth Low Energy SDK for Da Fit watches.'
  s.homepage = 'https://github.com/moyoung-dev/watch-sdk-ios'
  s.license = { :type => 'Commercial', :file => 'LICENSE' }
  s.author = { 'MO YOUNG LIMITED' => 'bill@moyoung.com' }
  s.source = { :git => "#{s.homepage}.git", :tag => "v#{s.version}" }
  s.ios.deployment_target = '12.0'
  s.cocoapods_version = '>= 1.12'

  # Prepare platform wrappers in the downloaded Pod only. Leave sdk/ untouched.
  s.prepare_command = <<-'SH'
    set -eu
    shasum -a 256 -c sdk/SHA256SUMS >/dev/null
    mkdir -p Vendor OTA/iphoneos OTA/iphonesimulator
    for name in SpeexKit JLLogHelper JLBmpConvertKit RTKLEFoundation RTKOTASDK; do
      xcodebuild -create-xcframework \
        -framework "$PWD/sdk/$name.framework" \
        -framework "$PWD/sdk/SimulatorDependencies/$name.framework" \
        -output "$PWD/Vendor/$name.xcframework"
    done
    cp -R sdk/OTAFramework.framework OTA/iphoneos/
    cp -R sdk/SimulatorDependencies/OTAFramework.framework OTA/iphonesimulator/
  SH
  s.vendored_frameworks = 'sdk/CRPSmartBand.xcframework', 'Vendor/*.xcframework'
  s.preserve_paths = 'OTA', 'THIRD_PARTY_NOTICES.txt'

  # OTA is already linked statically on iPhone. Only the simulator loads a stub.
  ota = '"$(PODS_ROOT)/CRPSmartBand/OTA/$(PLATFORM_NAME)"'
  s.user_target_xcconfig = {
    'FRAMEWORK_SEARCH_PATHS' => "$(inherited) #{ota}",
    'LD_RUNPATH_SEARCH_PATHS[sdk=iphonesimulator*]' => "$(inherited) #{ota}"
  }
end
