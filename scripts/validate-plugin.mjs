#!/usr/bin/env node
// =============================================================================
// validate-plugin.mjs — structural validator for the agents-devkit marketplace.
//
// Run directly with Node (>=20):
//   node scripts/validate-plugin.mjs            # human-readable report
//   node scripts/validate-plugin.mjs --json     # machine-readable report
//
// Exit code: 0 = clean, 1 = one or more errors. READ-ONLY.
//
// Validates:
//   1. .claude-plugin/marketplace.json schema & plugin entry paths.
//   2. Every plugin's .claude-plugin/plugin.json (name matches marketplace entry,
//      version/description present, no bundled .mcp.json in public repo).
//   3. Every plugin's agents/*.md frontmatter (name, description, tools, model).
//   4. Every plugin's skills/<skill>/ (SKILL.md frontmatter, name === folder,
//      and every intra-repo relative markdown/backtick file reference resolves).
//   5. Optional skills-additive/<skill>/ folders, core guidelines/, and warp/.
// =============================================================================

import { readFileSync, readdirSync, existsSync, statSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join, resolve, relative, basename } from 'node:path';

const REPO_ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const MARKETPLACE_PATH = join(REPO_ROOT, '.claude-plugin', 'marketplace.json');
const ADDITIVE_DIR = join(REPO_ROOT, 'skills-additive');
const JSON_OUT = process.argv.includes('--json');

const PATHLIKE = /^[^\s`]+\.(?:md|json|mjs|cjs|ts|js|py|ya?ml|toml)$/i;

const EXTERNAL_BASENAMES = new Set([
  'CLAUDE.md', 'AGENTS.md', 'GEMINI.md', 'README.md', 'CHANGELOG.md',
  'report.md', 'package.json', 'pyproject.toml', 'tsconfig.json', 'go.mod',
  'Makefile', 'marketplace.json', 'plugin.json', '.mcp.json',
  'settings.json', 'settings.local.json', 'guidelines.md',
]);

const errors = [];
const warnings = [];
const infos = [];
const err = (scope, msg) => errors.push({ scope, msg });
const warn = (scope, msg) => warnings.push({ scope, msg });
const info = (scope, msg) => infos.push({ scope, msg });

function listDirs(dir) {
  if (!existsSync(dir)) return [];
  return readdirSync(dir, { withFileTypes: true })
    .filter((d) => d.isDirectory())
    .map((d) => d.name);
}

function listFilesRec(dir, filterExt) {
  const out = [];
  if (!existsSync(dir)) return out;
  for (const d of readdirSync(dir, { withFileTypes: true })) {
    const p = join(dir, d.name);
    if (d.isDirectory()) out.push(...listFilesRec(p, filterExt));
    else if (!filterExt || d.name.toLowerCase().endsWith(filterExt)) out.push(p);
  }
  return out;
}

function parseFrontmatter(content) {
  const lines = content.split(/\r?\n/);
  if (lines[0].trim() !== '---') return null;
  let end = -1;
  for (let i = 1; i < lines.length; i++) {
    if (lines[i].trim() === '---') { end = i; break; }
  }
  if (end === -1) return null;

  const block = lines.slice(1, end);
  const keys = {};
  let current = null;
  for (const line of block) {
    const m = line.match(/^([A-Za-z0-9_-]+):(.*)$/);
    if (m && !/^\s/.test(line)) {
      current = m[1];
      keys[current] = m[2].trim();
    } else if (current !== null) {
      keys[current] = (keys[current] + ' ' + line.trim()).trim();
    }
  }
  return keys;
}

function unquote(s) {
  const t = s.trim();
  if ((t.startsWith('"') && t.endsWith('"')) || (t.startsWith("'") && t.endsWith("'"))) {
    return t.slice(1, -1);
  }
  return t;
}

function hasContent(v) {
  if (!v) return false;
  return v.replace(/^[>|][+-]?\s*/, '').trim().length > 0;
}

function extractReferences(content) {
  const body = content.replace(/```[\s\S]*?```/g, '').replace(/~~~[\s\S]*?~~~/g, '');
  const refs = new Set();

  for (const m of body.matchAll(/`([^`\n]+)`/g)) {
    refs.add(m[1].trim());
  }
  for (const m of body.matchAll(/\[[^\]]*\]\(([^)\s]+)(?:\s+[^)]*)?\)/g)) {
    let t = m[1].trim();
    if (t.startsWith('<') && t.endsWith('>')) t = t.slice(1, -1);
    refs.add(t.replace(/[#?].*$/, ''));
  }
  return [...refs];
}

function shouldCheck(token) {
  if (!token) return false;
  if (token.includes('<') || token.includes('>') || token.includes('*')) return false;
  if (token.includes('://') || token.startsWith('#') || token.startsWith('mailto:')) return false;
  if (!PATHLIKE.test(token)) return false;
  if (token.startsWith('node_modules/') || token.startsWith('docs/')) return false;
  if (EXTERNAL_BASENAMES.has(basename(token))) return false;
  const isExplicitRel = token.startsWith('./') || token.startsWith('../');
  const isBareSibling = !token.includes('/');
  return isExplicitRel || isBareSibling;
}

function readJson(path, scope) {
  if (!existsSync(path)) {
    err(scope, `missing ${relative(REPO_ROOT, path)}`);
    return null;
  }
  try {
    return JSON.parse(readFileSync(path, 'utf8'));
  } catch (e) {
    err(scope, `invalid JSON in ${relative(REPO_ROOT, path)}: ${e.message}`);
    return null;
  }
}

function validateSkill(labelPrefix, skillsDir, skillName) {
  const label = `${labelPrefix}/${skillName}`;
  const skillDir = join(skillsDir, skillName);
  const skillMd = join(skillDir, 'SKILL.md');

  if (!existsSync(skillMd)) {
    err(label, 'missing SKILL.md');
    return;
  }

  const content = readFileSync(skillMd, 'utf8');
  const fm = parseFrontmatter(content);
  if (!fm) {
    err(label, 'SKILL.md has no YAML frontmatter (--- … ---)');
  } else {
    const name = fm.name ? unquote(fm.name) : '';
    if (!name) err(label, 'frontmatter is missing non-empty `name`');
    else if (name !== skillName) err(label, `frontmatter name "${name}" != folder "${skillName}"`);

    if (!hasContent(fm.description)) err(label, 'frontmatter is missing non-empty `description`');
    if (!hasContent(fm['allowed-tools'])) warn(label, 'frontmatter has no `allowed-tools`');
  }

  for (const file of listFilesRec(skillDir, '.md')) {
    const fileDir = dirname(file);
    const rel = relative(REPO_ROOT, file);
    const refs = extractReferences(readFileSync(file, 'utf8'));
    for (const token of refs) {
      if (!shouldCheck(token)) continue;
      const target = resolve(fileDir, token);
      if (!existsSync(target)) {
        err(label, `${rel} references \`${token}\` → not found on disk`);
      }
    }
  }
}

function validateAgent(pluginName, agentFile) {
  const expectedName = basename(agentFile, '.md');
  const label = `plugins/${pluginName}/agents/${expectedName}`;
  const fm = parseFrontmatter(readFileSync(agentFile, 'utf8'));
  if (!fm) {
    err(label, 'agent file has no YAML frontmatter');
    return;
  }
  const name = fm.name ? unquote(fm.name) : '';
  if (!name) err(label, 'frontmatter missing `name`');
  else if (name !== expectedName) err(label, `frontmatter name "${name}" != filename "${expectedName}"`);
  if (!hasContent(fm.description)) err(label, 'frontmatter missing `description`');
  if (!hasContent(fm.tools)) err(label, 'frontmatter missing `tools`');
  if (!hasContent(fm.model)) warn(label, 'frontmatter missing `model`');
}

// --- run --------------------------------------------------------------------

let pluginCount = 0;
let agentCount = 0;
let skillCount = 0;

// 1. Validate marketplace.json
const marketplace = readJson(MARKETPLACE_PATH, 'marketplace');
if (marketplace) {
  if (!marketplace.name) err('marketplace', 'missing top-level `name`');
  if (!marketplace.owner?.name) err('marketplace', 'missing `owner.name`');
  if (!Array.isArray(marketplace.plugins) || marketplace.plugins.length === 0) {
    err('marketplace', 'missing non-empty `plugins` array');
  } else {
    for (const entry of marketplace.plugins) {
      if (!entry.name || !entry.source) {
        err('marketplace', 'plugin entry missing `name` or `source`');
        continue;
      }
      if (typeof entry.source !== 'string') continue;

      const pluginDir = resolve(REPO_ROOT, entry.source);
      if (!existsSync(pluginDir)) {
        err(`plugins/${entry.name}`, `source path "${entry.source}" does not exist`);
        continue;
      }
      pluginCount++;

      // 2. Validate plugin.json & zero-MCP rule
      const manifest = readJson(join(pluginDir, '.claude-plugin', 'plugin.json'), `plugins/${entry.name}`);
      if (manifest) {
        if (manifest.name !== entry.name) {
          err(`plugins/${entry.name}`, `plugin.json name "${manifest.name}" != marketplace entry name "${entry.name}"`);
        }
        if (!manifest.version) err(`plugins/${entry.name}`, 'plugin.json missing `version`');
        if (!manifest.description) err(`plugins/${entry.name}`, 'plugin.json missing `description`');
        if (manifest.mcpServers) err(`plugins/${entry.name}`, 'public plugin.json must not declare `mcpServers`');
      }
      if (existsSync(join(pluginDir, '.mcp.json'))) {
        err(`plugins/${entry.name}`, 'unexpected .mcp.json found (public repo must remain zero-MCP)');
      }

      // 3. Validate agents
      const agentsDir = join(pluginDir, 'agents');
      for (const agentFile of listFilesRec(agentsDir, '.md')) {
        agentCount++;
        validateAgent(entry.name, agentFile);
      }

      // 4. Validate skills
      const skillsDir = join(pluginDir, 'skills');
      if (!existsSync(skillsDir)) {
        err(`plugins/${entry.name}`, 'missing skills/ directory');
      } else {
        for (const skillName of listDirs(skillsDir)) {
          if (skillName.startsWith('.')) continue;
          if (!statSync(join(skillsDir, skillName)).isDirectory()) continue;
          skillCount++;
          validateSkill(`plugins/${entry.name}/skills`, skillsDir, skillName);
        }
      }
    }
  }
}

// 5. Validate additive skills (if any)
if (existsSync(ADDITIVE_DIR)) {
  for (const skillName of listDirs(ADDITIVE_DIR)) {
    if (skillName.startsWith('.')) continue;
    if (!statSync(join(ADDITIVE_DIR, skillName)).isDirectory()) continue;
    skillCount++;
    validateSkill('skills-additive', ADDITIVE_DIR, skillName);
  }
}

// 6. Validate required cross-agent assets
for (const reqFile of [
  'guidelines/base.md',
  'guidelines/personal.md',
  'guidelines/work.md',
  'warp/rules.md',
  'install/install.sh',
]) {
  if (!existsSync(join(REPO_ROOT, reqFile))) {
    err('repo', `missing required file: ${reqFile}`);
  }
}

// --- report -----------------------------------------------------------------

if (JSON_OUT) {
  console.log(JSON.stringify({ pluginCount, agentCount, skillCount, errors, warnings, infos }, null, 2));
} else {
  for (const i of infos) console.log(`  info   ${i.scope}: ${i.msg}`);
  for (const w of warnings) console.log(`  warn   ${w.scope}: ${w.msg}`);
  for (const e of errors) console.log(`  ERROR  ${e.scope}: ${e.msg}`);
  console.log('');
  if (errors.length === 0) {
    console.log(
      `OK — ${pluginCount} plugin(s), ${agentCount} agent(s), ${skillCount} skill(s) validated, no errors` +
      (warnings.length ? `, ${warnings.length} warning(s)` : '') + '.'
    );
  } else {
    console.log(`FAILED — ${errors.length} error(s) across ${pluginCount} plugin(s), ${agentCount} agent(s), ${skillCount} skill(s).`);
  }
}

process.exit(errors.length === 0 ? 0 : 1);
