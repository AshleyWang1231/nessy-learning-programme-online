'use strict';
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const manifest = JSON.parse(fs.readFileSync(path.join(root, 'manifest.json'), 'utf8'));
const files = Object.keys(manifest.files).filter(name => name.startsWith('user/') && name.endsWith('.nlp')).sort();
const bundle = Object.fromEntries(files.map(name => [name, fs.readFileSync(path.join(root, name)).toString('base64')]));
fs.writeFileSync(path.join(root, 'course-starter-data.json'), JSON.stringify(bundle));
