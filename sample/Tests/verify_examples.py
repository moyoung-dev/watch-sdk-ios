"""Compare both guide translations, Sample actions and Swift call sites. Uses the bundled XCFramework."""
import argparse
import collections
import json
import pathlib
import re

root = pathlib.Path(__file__).resolve().parents[1]
app = root / 'WatchSample'
docs = root.parent / 'docs'
guide = docs / 'index.html'
version = json.loads((docs / 'versions.json').read_text())['latest']
repository = 'https://github.com/moyoung-dev/watch-sdk-ios/blob/'
locations = {}
modules = json.loads((app / 'GuideCatalog.json').read_text())
actions = [action for module in modules for action in module['actions']]
lookup = {a['id']: a for a in actions}
sources = {path.stem: path.read_text() for path in app.glob('*.swift')}
counts = collections.Counter(a['kind'] for a in actions)
assert len(lookup) == len(actions) == 444 and counts['event'] == 80
assert len({m['id'] for m in modules}) == len(modules) == 78
# These SDK symbols are intentionally omitted from the sample and both guides.
excluded_methods = {
    'setMessage', 'getCurrentLanguage', 'getFeatures', 'connectedPeripherial',
    'getDominantHand', 'setDominantHand', 'sendCalibration',
}
guide_html = guide.read_text()
for name in excluded_methods:
    assert name not in guide_html, f'Unexpected guide reference to {name}'
    assert all(name not in source for source in sources.values()), f'Unexpected Swift reference to {name}'
# Verify each published architecture, including overloaded methods.
xc = root.parent / 'sdk/CRPSmartBand.xcframework'
for folder, triple in [('ios-arm64', 'arm64-apple-ios'),
                       ('ios-arm64_x86_64-simulator', 'arm64-apple-ios-simulator'),
                       ('ios-arm64_x86_64-simulator', 'x86_64-apple-ios-simulator')]:
    module = xc / folder / 'CRPSmartBand.framework/Modules/CRPSmartBand.swiftmodule'
    sdk = (module / f'{triple}.swiftinterface').read_text()
    for kind, section, pattern in (
        ('method', 'class CRPSmartBandSDK ', r'open func (\w+)\('),
        ('event', 'protocol CRPManagerDelegate ', r'func (\w+)\(')
    ):
        body = sdk.split(section, 1)[1].split('\n}', 1)[0]
        declared = collections.Counter(re.findall(pattern, body))
        if kind == 'method':
            for excluded in excluded_methods:
                declared.pop(excluded, None)
        actual = collections.Counter(a['method'] for a in actions if (a['kind'] == 'event') == (kind == 'event'))
        assert declared == actual, (kind, declared - actual, actual - declared)
    print(f'Checked CRPSmartBandSDK and CRPManagerDelegate for {triple}.')

dispatcher = sources['WatchExamples'].split('switch command.id {', 1)[1].split('default:', 1)[0]
routes = collections.Counter(re.findall(r'"([\w-]+)"', dispatcher))
assert routes == collections.Counter(a['id'] for a in actions if a['kind'] not in ('event', 'device'))
for locale in ('', 'en-'):
    anchors = re.findall(r'<details class="usage" id="' + locale + r'(use-|callback-)([\w-]+)" data-member="(\w+)"', guide_html)
    expected = [('callback-' if a['kind'] == 'event' else 'use-', a['id'], a['method']) for a in actions]
    assert sorted(anchors) == sorted(expected), set(anchors) ^ set(expected)


def verify_fields(fields):
    assert len({f['key'] for f in fields}) == len(fields)
    for f in fields:
        if f['kind'] == 'choice':
            assert f['preset'] in [x.split(' ')[0] for x in f['choices']], f
        if f['kind'] == 'rows':
            verify_fields(f['children'])


def locate(action):
    name, key = action['method'], action['id']
    verify_fields(action['fields'])
    assert name not in excluded_methods
    for relation in ('readback', 'stop', 'event'):
        if relation in action:
            assert lookup[action[relation]]['kind'] == {'readback': 'read', 'stop': 'stop', 'event': 'event'}[relation], key
    for required in action.get('requires', []):
        assert required in lookup
    if action['kind'] == 'event':
        pattern = r'func ' + name + r'\('
        file = 'DelegateExamples' if re.search(pattern, sources['DelegateExamples']) else 'DeviceSession'
        assert 'deliver("' + name + '"' in sources[file], name
    elif action['kind'] == 'device':
        pattern = r'sdk\?\.' + name + r'\b'
        file = 'DeviceSession'
    else:
        file = 'WatchExamples'
        pattern = '        case "' + key + '":\n'
        block = sources[file].rsplit(pattern, 1)[-1].split('\n        case ')[0].split('\n        default:')[0]
        assert 'sdk.' + name + '(' in block, key
        for callback in action.get('callbacks', []):
            assert '"' + callback + '"' in block, (key, callback)
        position = sources[file].rindex(pattern)
        return file, sources[file].count('\n', 0, position) + 1
    position = re.search(pattern, sources[file]).start()
    return file, sources[file].count('\n', 0, position) + 1


index = ['# Swift Sample · 功能索引 / Example index', '',
         '[中文说明](README_CN.md) · [English](README.md)', '',
         '在功能页搜索方法名。点击指南链接查看用法，点击 Swift 跳转到真机实现。', '',
         'Search Features by method name. Guide links open the corresponding example. Swift links point to device code.', '']
for module in modules:
    index += [f"## §{module['chapter']} {module['zh']} · {module['en']}", '',
              '| 搜索词 / Search | 说明 / Action | 指南 / Guide | Source |', '| --- | --- | --- | --- |']
    for action in module['actions']:
        file, line = locate(action)
        anchor = ('callback-' if action['kind'] == 'event' else 'use-') + action['id']
        locations[anchor] = f'sample/WatchSample/{file}.swift#L{line}'
        path = 'https://moyoung-dev.github.io/watch-sdk-ios/#'
        links = f'[中文]({path}{anchor}) · [EN]({path}en-{anchor})'
        label = action['method']
        if '[UInt8]' in action['signature']:
            label += ' · [UInt8]'
        if action['id'].endswith('-data'):
            label += ' · Data'
        desc = (action['zh'] + ' / ' + action['en']).replace('|', r'\|')
        index.append(f'| `{label}` | {desc} | {links} | [Swift](WatchSample/{file}.swift#L{line}) |')
    index.append('')
def link_source(match):
    body, en, anchor = match.groups()
    if anchor not in locations:
        return match[0]
    label = 'View Swift source' if en else '查看 Swift 源码'
    href = repository + 'main/' + locations[anchor]
    return f'{body}<a href="{href}" class="source-link" target="_blank" rel="noopener">{label} ↗</a></div></details>'


parser = argparse.ArgumentParser()
parser.add_argument('--write', action='store_true', help='regenerate the example index and guide source links')
update = parser.parse_args().write
html = re.sub(r'<a [^>]*class="source-link"[^>]*>[^<]*</a>', '', guide_html)
html = re.sub(r'(<details class="usage" id="(en-)?((?:use-|callback-)[\w-]+)".*?)</div></details>',
              link_source, html, flags=re.S)
assert html.count('class="source-link"') == 2 * len(actions)
snapshot = docs / 'versions' / version / 'index.html'
for path, content in [(root / 'EXAMPLES.md', '\n'.join(index)), (guide, html),
                      (snapshot, html.replace(repository + 'main/', repository + f'v{version}/'))]:
    if update:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content)
    assert path.read_text() == content, f'{path} is out of date. Run with --write.'
print(len(modules), 'modules,', len(actions), 'entries,', dict(counts))
