"""Run from the repository root. Use --package to prepare local Release assets."""
import argparse
import hashlib
import json
from pathlib import Path
import plistlib
import re
import subprocess
import sys
import tempfile
from urllib.parse import unquote
from zipfile import ZIP_DEFLATED, ZipFile

SITE = 'https://moyoung-dev.github.io/watch-sdk-ios/'
PODSPEC = 'CRPSmartBand.podspec'
DYNAMIC = {'CRPSmartBand', 'SpeexKit', 'JLBmpConvertKit', 'JLLogHelper', 'RTKLEFoundation', 'RTKOTASDK'}
SDK = Path('sdk')
XC = SDK / 'CRPSmartBand.xcframework'
SIM = SDK / 'SimulatorDependencies'
DEVICE_ID = 'ios-arm64'
SIM_ID = 'ios-arm64_x86_64-simulator'
SLICES = {
    XC / DEVICE_ID / 'CRPSmartBand.framework': ('arm64-apple-ios',),
    XC / SIM_ID / 'CRPSmartBand.framework': ('arm64-apple-ios-simulator', 'x86_64-apple-ios-simulator'),
}
PRIVACY = 'PrivacyInfo.xcprivacy'
MANIFESTS = {folder / PRIVACY for folder in SLICES}
# mergeFramework embeds build paths in the signed Mach-O files and Swift source indexes.
# Only these exact paths may contain a home directory. Credential checks still apply.
BUILD_OUTPUTS = {folder / 'CRPSmartBand' for folder in SLICES}
MODULE_METADATA = set()
for folder, triples in SLICES.items():
    module = folder / 'Modules/CRPSmartBand.swiftmodule'
    for triple in triples:
        index = module / 'Project' / f'{triple}.swiftsourceinfo'
        BUILD_OUTPUTS.add(index)
        MODULE_METADATA.update((index, module / f'{triple}.abi.json', module / f'{triple}.private.swiftinterface'))
VENDORS = (DYNAMIC - {'CRPSmartBand'}) | {'OTAFramework'}
ROOT_DOCS = {'README.md', 'README_CN.md', 'LICENSE', 'THIRD_PARTY_NOTICES.txt',
             'SECURITY.md', 'SUPPORT.md', 'CHANGELOG.md'}
PRIVATE = re.compile(
    rb'/Volumes/|/private/(?:var|tmp)/|DEVELOPMENT_TEAM\s*=\s*\w|'
    rb'BEGIN [A-Z ]*PRIVATE KEY|(?:github_pat_|ghp_)\w{20,}|'
    rb'(?i:(?:password|api_key|secret|access_token)\s*[:=]\s*["\x27]\S{5,})')
SAMPLE = re.compile(
    r'sample/(?:WatchSample/\w+\.swift|WatchSample/(?:en|zh-Hans)\.lproj/InfoPlist\.strings|'
    r'WatchSample/Assets\.xcassets/(?:AppIcon\.appiconset/)?(?:Contents\.json|WatchSample\.png)|'
    r'Tests/(?:WatchSampleUITests\.swift|SimulatorChecks/main\.swift|check-simulator\.sh|verify_examples\.py))')


def require(condition, detail):
    if not condition:
        raise ValueError(detail)


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def check_privacy():
    manifests = [plistlib.loads(path.read_bytes()) for path in MANIFESTS]
    require(manifests[0] == manifests[1], 'Device and simulator privacy manifests differ')
    entries = manifests[0].get('NSPrivacyAccessedAPITypes', [])
    for category, reason in [('UserDefaults', 'CA92.1'), ('FileTimestamp', 'C617.1')]:
        require(any(entry.get('NSPrivacyAccessedAPIType') == 'NSPrivacyAccessedAPICategory' + category
                    and reason in entry.get('NSPrivacyAccessedAPITypeReasons', []) for entry in entries),
                f'{PRIVACY}: missing {category} reason {reason}')
    return manifests[0]


def check_files(meta):
    required = ROOT_DOCS | {
        *(str(path) for path in MANIFESTS),
        PODSPEC, '.github/check-pods.rb',
        '.gitignore', '.gitattributes', '.github/check.py', '.github/workflows/ios.yml', '.github/pull_request_template.md',
        'docs/index.html', 'docs/versions.json', 'docs/.nojekyll', 'sdk/SHA256SUMS',
        'sample/README.md', 'sample/README_CN.md', 'sample/EXAMPLES.md', 'sample/embed-device-frameworks.sh',
        'sample/Signing.xcconfig',
        'sample/WatchSample/Info.plist', 'sample/WatchSample/GuideCatalog.json',
        'sample/WatchSample.xcodeproj/project.pbxproj',
        'sample/WatchSample.xcodeproj/xcshareddata/xcschemes/WatchSample.xcscheme',
        *(f'docs/versions/{v}/index.html' for v in meta['versions']),
        *(f'screenshots/{lang}-{tab}.png' for lang in ('en', 'zh-Hans') for tab in ('device', 'features', 'logs')),
        *(f'.github/ISSUE_TEMPLATE/{key}.yml' for key in
          ('bug_report', 'config', 'device_compatibility', 'documentation', 'feature_request')),
    }
    files = set(subprocess.check_output(
        ['git', 'ls-files', '--cached', '--others', '--exclude-standard', '-z'], text=True).split('\0')) - {''}
    require('sample/Signing.local.xcconfig' not in files, 'Keep Signing.local.xcconfig out of Git')
    require(required <= files, f'Missing files: {required - files}')
    checksums = []
    for name in sorted(files):
        path = Path(name)
        require(path.is_file() and not path.is_symlink(), name)
        if name.startswith('sdk/') and name != 'sdk/SHA256SUMS':
            if path.parts[1] == XC.name:
                require(path.parts[2] in (DEVICE_ID, SIM_ID, 'Info.plist', '_CodeSignature'), name)
                if path.parts[2] in (DEVICE_ID, SIM_ID):
                    require(path.parts[3] == 'CRPSmartBand.framework', name)
                lib = 'CRPSmartBand'
            else:
                folder = path.parts[2] if path.parts[1] == SIM.name else path.parts[1]
                lib = Path(folder).stem
                require(lib in VENDORS and folder == lib + '.framework', name)
            if path.parent.name == '_CodeSignature':
                require(XC in path.parents and path.name in
                        {'CodeSignature', 'CodeDirectory', 'CodeResources', 'CodeRequirements'}, name)
            elif path.name.endswith(('.abi.json', '.swiftsourceinfo', '.private.swiftinterface')):
                require(path in MODULE_METADATA, name)
            else:
                require(path in MANIFESTS or path.name in (lib, 'Info.plist', 'RELEASE.md', 'module.modulemap')
                        or path.suffix in ('.h', '.swiftinterface', '.swiftdoc'), name)
            checksums.append(f'{digest(path)}  {name}')
        else:
            require(name in required or SAMPLE.fullmatch(name), f'Unexpected file: {name}')
        if name != '.github/check.py':
            data = path.read_bytes()
            if path.suffix in ('.pbxproj', '.xcconfig'):
                require(not re.search(rb'\b(?:DEVELOPMENT_TEAM|DevelopmentTeam|expectedSignature)\b', data),
                        f'Signing identity in {name}. Keep your team in sample/Signing.local.xcconfig.')
            require(not PRIVATE.search(data), f'Check for private data: {name}')
            if b'/Users/' in data:
                require(path in BUILD_OUTPUTS, f'Check for private data: {name}')
                print(f'Build paths retained in signed SDK: {path}')
    require(checksums == Path('sdk/SHA256SUMS').read_text().splitlines(), 'SDK file list or checksum changed')
    return files


def check_docs(files, version):
    html = Path('docs/index.html').read_text()
    podspec = Path(PODSPEC).read_text()
    repo = 'https://github.com/moyoung-dev/watch-sdk-ios'
    require(f"s.version = '{version}'" in podspec and f"s.homepage = '{repo}'" in podspec, PODSPEC)
    pod = f"pod 'CRPSmartBand', :git => '{repo}.git', :tag => 'v{version}'"
    require(html.count(pod) == 2, 'CocoaPods instructions in both guides')
    require('CRPSmartBand.xcframework' in html and 'SimulatorDependencies' in html, 'Guide integration steps')
    ids = set(re.findall(r'\bid="([^"]+)"', html))
    for ref in re.findall(r'href="#([^"]+)"', html):
        require(unquote(ref) in ids, ref)
    for name in ROOT_DOCS | {'sample/README.md', 'sample/README_CN.md', 'sample/EXAMPLES.md'}:
        if not name.endswith('.md'):
            continue
        text = Path(name).read_text()
        if 'README' in name:
            require(version in text, name)
        if name in ('README.md', 'README_CN.md'):
            require(pod in text, f'CocoaPods instructions in {name}')
            require(all(key in text for key in ('CRPSmartBand.xcframework', 'SimulatorDependencies',
                                                'bluetooth-central', 'WatchSample.xcodeproj', 'sample/EXAMPLES.md')),
                    f'Missing integration steps: {name}')
        for link, img in re.findall(r'\]\(([^)]+)\)|<img src="([^"]+)"', text):
            url, _, anchor = unquote(link or img).partition('#')
            if url.startswith(SITE):
                require(url in (SITE, SITE + f'versions/{version}/'), url)
                require(anchor in ids, anchor)
                if 'README' in name:
                    require(anchor.startswith('en-') == ('_CN' not in name), anchor)
            elif not url.startswith('https://'):
                target = (Path(name).parent / url).resolve().relative_to(Path.cwd())
                require(str(target) in files or target.is_dir(), target)
                if target.suffix == '.html':
                    require(not anchor or anchor in ids, anchor)
                if target.suffix == '.swift' and anchor:
                    require(1 <= int(anchor[1:]) <= len(target.read_text().splitlines()), anchor)
    subprocess.run([sys.executable, 'sample/Tests/verify_examples.py'], check=True)


def check_sdk(version, archive):
    privacy = check_privacy()
    libraries = plistlib.loads((XC / 'Info.plist').read_bytes())['AvailableLibraries']
    require(len(libraries) == 2 and {item['LibraryIdentifier'] for item in libraries} == {DEVICE_ID, SIM_ID},
            'XCFramework must contain iOS and iOS Simulator slices')
    for item in libraries:
        key = item['LibraryIdentifier']
        simulator = key == SIM_ID
        archs = {'arm64', 'x86_64'} if simulator else {'arm64'}
        require(item['SupportedPlatform'] == 'ios' and item['LibraryPath'] == 'CRPSmartBand.framework'
                and item.get('SupportedPlatformVariant') == ('simulator' if simulator else None)
                and set(item['SupportedArchitectures']) == archs, key)
        for lib in VENDORS | {'CRPSmartBand'}:
            base = XC / key if lib == 'CRPSmartBand' else (SIM if simulator else SDK)
            folder = base / f'{lib}.framework'
            require((folder / lib).is_file(), folder)
            info = plistlib.loads((folder / 'Info.plist').read_bytes())
            expected = version if lib == 'CRPSmartBand' else ('1.14.0' if lib.startswith('RTK') else '1.0')
            require(info['CFBundleShortVersionString'] == expected, folder)
            if lib == 'CRPSmartBand' or simulator:
                require(info['CFBundleSupportedPlatforms'] == ['iPhoneSimulator' if simulator else 'iPhoneOS'], folder)
                if sys.platform == 'darwin':
                    actual = subprocess.check_output(['xcrun', 'lipo', '-archs', folder / lib], text=True)
                    require(set(actual.split()) == archs, folder)
    if sys.platform == 'darwin':
        for signed in (*SLICES, XC):
            subprocess.run(['codesign', '--verify', '--deep', '--strict', signed], check=True)
    project = Path('sample/WatchSample.xcodeproj/project.pbxproj').read_text()
    require(set(re.findall(r'MARKETING_VERSION = ([^;]+);', project)) == {version}, 'Sample version')
    require('bluetooth-central' in plistlib.loads(Path('sample/WatchSample/Info.plist').read_bytes())['UIBackgroundModes'],
            'Missing Bluetooth restoration mode')
    if archive:
        app = archive / 'Products/Applications/WatchSample.app'
        info = plistlib.loads((app / 'Info.plist').read_bytes())
        require(info['CFBundleShortVersionString'] == version, 'Archive version')
        require('bluetooth-central' in info['UIBackgroundModes'] and info['NSBluetoothAlwaysUsageDescription'],
                'Archive Bluetooth settings')
        frameworks = app / 'Frameworks'
        require({p.stem for p in frameworks.glob('*.framework')} == DYNAMIC, 'Unexpected framework set')
        manifest = frameworks / 'CRPSmartBand.framework' / PRIVACY
        require(manifest.is_file() and plistlib.loads(manifest.read_bytes()) == privacy,
                'Archived SDK privacy manifest missing or changed')
        for lib in DYNAMIC:
            binary = frameworks / f'{lib}.framework' / lib
            require(binary.is_file(), lib)
            if sys.platform == 'darwin':
                build = subprocess.check_output(['xcrun', 'vtool', '-arch', 'arm64', '-show-build', binary], text=True)
                require('IOSSIMULATOR' not in build and ('platform IOS' in build or 'LC_VERSION_MIN_IPHONEOS' in build), lib)


def check_simulator():
    # The demo uses fixtures. Link a separate client to exercise both real module interfaces.
    with tempfile.TemporaryDirectory() as tmp:
        client = Path(tmp) / 'main.swift'
        client.write_text('import CRPSmartBand\nfunc read(_ sdk: CRPSmartBandSDK) { sdk.getBattery { _, _ in } }\n')
        sdk = subprocess.check_output(['xcrun', '--sdk', 'iphonesimulator', '--show-sdk-path'], text=True).strip()
        for arch in ('arm64', 'x86_64'):
            subprocess.run(['xcrun', '--sdk', 'iphonesimulator', 'swiftc', '-sdk', sdk,
                            '-target', f'{arch}-apple-ios16.0-simulator', '-swift-version', '5',
                            '-F', XC / SIM_ID, '-F', SIM, '-framework', 'CRPSmartBand',
                            client, '-o', Path(tmp) / arch], check=True)


def package(files, version):
    out = Path('dist')
    out.mkdir(exist_ok=True)
    guide = out / f'MoYoung-Watch-iOS-Guide-{version}.html'
    guide.write_bytes(Path(f'docs/versions/{version}/index.html').read_bytes())
    bundle = out / f'MoYoung-Watch-iOS-SDK-{version}.zip'
    with ZipFile(bundle, 'w', compression=ZIP_DEFLATED) as package:
        for name in sorted(files):
            if name in ROOT_DOCS or name == PODSPEC or name.startswith(('docs/', 'sample/', 'screenshots/', 'sdk/')):
                package.write(name, bundle.stem + '/' + name)
    with ZipFile(bundle) as package:
        require(package.testzip() is None, 'Invalid ZIP')
        for line in (SDK / 'SHA256SUMS').read_text().splitlines():
            expected, name = line.split('  ', 1)
            data = package.read(bundle.stem + '/' + name)
            require(hashlib.sha256(data).hexdigest() == expected, f'Packaged SDK mismatch: {name}')
    (out / 'SHA256SUMS').write_text(''.join(f'{digest(p)}  {p.name}\n' for p in (guide, bundle)))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--archive', type=Path)
    parser.add_argument('--simulator', action='store_true')
    parser.add_argument('--package', action='store_true')
    options = parser.parse_args()
    metadata = json.loads(Path('docs/versions.json').read_text())
    latest = metadata['latest']
    require(latest in metadata['versions'] and all(re.fullmatch(r'\d+\.\d+\.\d+', v) for v in metadata['versions']),
            'Invalid versions.json')
    public = check_files(metadata)
    check_sdk(latest, options.archive)
    check_docs(public, latest)
    if options.simulator:
        check_simulator()
    if options.package:
        package(public, latest)
    print(f'Checked {len(public)} public files for SDK {latest}')
