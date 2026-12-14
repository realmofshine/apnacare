#!/usr/bin/env node
// Run after `flutter create .` — idempotent.
// Android: INTERNET permission for release builds; cleartext HTTP to the dev API in debug builds only.
// iOS: allow plain HTTP to localhost / local network during development.
const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..');
let changed = 0;

function patch(rel, fn) {
  const file = path.join(root, rel);
  if (!fs.existsSync(file)) {
    console.warn(`skip: ${rel} not found (did you run flutter create?)`);
    return;
  }
  const before = fs.readFileSync(file, 'utf8');
  const after = fn(before);
  if (after !== before) {
    fs.writeFileSync(file, after);
    changed++;
    console.log(`patched: ${rel}`);
  } else {
    console.log(`ok:      ${rel}`);
  }
}

patch('android/app/src/main/AndroidManifest.xml', (xml) =>
  xml.includes('android.permission.INTERNET')
    ? xml
    : xml.replace(/(<manifest[^>]*>)/, '$1\n    <uses-permission android:name="android.permission.INTERNET"/>'),
);

patch('android/app/src/debug/AndroidManifest.xml', (xml) =>
  xml.includes('usesCleartextTraffic')
    ? xml
    : xml.replace('</manifest>', '    <application android:usesCleartextTraffic="true"/>\n</manifest>'),
);

patch('ios/Runner/Info.plist', (plist) =>
  plist.includes('NSAppTransportSecurity')
    ? plist
    : plist.replace(
        /<dict>/,
        '<dict>\n\t<key>NSAppTransportSecurity</key>\n\t<dict>\n\t\t<key>NSAllowsLocalNetworking</key>\n\t\t<true/>\n\t</dict>',
      ),
);

console.log(changed ? `Done (${changed} file(s) changed).` : 'Nothing to change.');
