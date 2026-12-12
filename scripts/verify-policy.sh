#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

node <<'NODE'
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { execFileSync } = require('node:child_process');
const read = file => fs.readFileSync(file, 'utf8');

const pkg = JSON.parse(read('package.json'));
const skill = 'orchestration-policy';
assert.equal(pkg.name, 'agent-orchestration-policy');
assert.equal(pkg.private, true);
assert.match(pkg.version, /^\d+\.\d+\.\d+$/);
assert.deepEqual(pkg.pi, {skills: ['./skills/' + skill]});
for (const key of ['scripts', 'dependencies', 'devDependencies', 'optionalDependencies', 'peerDependencies']) {
  assert(!(key in pkg), 'Unexpected package field: ' + key);
}

const entry = pkg.pi.skills[0] + '/SKILL.md';
const parts = read(entry).split(/^---\s*$/m);
assert(parts[0] === '' && parts[2]?.trim(), 'Expected skill frontmatter and body');
assert.match(parts[1], /^name: orchestration-policy$/m);
assert.match(parts[1], /^description: +\S.*$/m);

for (const file of ['AGENTS.md', entry, 'README.md', 'COMPATIBILITY.md',
                    'CONTRIBUTING.md', 'CHANGELOG.md', 'tests/scenarios.md']) {
  const content = read(file);
  assert(content.trim(), 'Empty file: ' + file);
  for (const [, target] of content.matchAll(/\]\(([^)#\s]+)(?:#[^)]*)?\)/g)) {
    if (/^https?:/.test(target)) continue;
    const resolved = path.resolve(path.dirname(file), target);
    assert(fs.existsSync(resolved), file + ' has broken link to ' + target);
  }
}

const files = execFileSync('git', ['ls-files', '-z'], {encoding: 'utf8'}).split('\0');
const runtime = /(^|\/)((sessions|reviews|npm)\/|.*\.(log|jsonl)$|(auth|models|models-store|pi-multi-account-proxy-oauth|provider-failover(-state)?)\.json$)/;
for (const file of files) assert(!runtime.test(file), 'Tracked runtime file: ' + file);
console.log('Policy repository verification passed.');
NODE
