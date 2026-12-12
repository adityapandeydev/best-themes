// Writes the role colours from themes/roles.json into the editor themes.
//   node scripts/build-themes.mjs           update the theme files
//   node scripts/build-themes.mjs --check   fail if a theme file is out of date
import { readFileSync, writeFileSync } from 'node:fs';

const root = new URL('../', import.meta.url);
const readText = (path) => readFileSync(new URL(path, root), 'utf8');
const readJson = (path) => JSON.parse(readText(path));

// Generated TextMate rules carry this prefix so a rebuild can replace them.
const ROLE_RULE = 'Role: ';

const { roles, themes } = readJson('themes/roles.json');
const vscodeMap = readJson('themes/mappings/vscode.json');

function assertKnownRoles(names, where) {
  for (const name of names) {
    if (!roles[name]) throw new Error(`Unknown role "${name}" in ${where}`);
  }
}

function buildVscode(theme, colors) {
  const semanticTokenColors = {};
  for (const [role, selectors] of Object.entries(vscodeMap.semantic)) {
    for (const selector of selectors) {
      if (semanticTokenColors[selector]) throw new Error(`Semantic selector "${selector}" is mapped twice`);
      semanticTokenColors[selector] = { foreground: colors[role], italic: roles[role].italic };
    }
  }

  const ownRules = theme.tokenColors.filter((rule) => !rule.name?.startsWith(ROLE_RULE));
  const roleRules = Object.entries(vscodeMap.textmate).map(([role, scope]) => ({
    name: ROLE_RULE + role,
    scope,
    settings: { foreground: colors[role], fontStyle: roles[role].italic ? 'italic' : '' },
  }));

  return { ...theme, semanticTokenColors, tokenColors: [...ownRules, ...roleRules] };
}

assertKnownRoles(Object.keys(vscodeMap.semantic), 'vscode.json (semantic)');
assertKnownRoles(Object.keys(vscodeMap.textmate), 'vscode.json (textmate)');

const check = process.argv.includes('--check');
let stale = false;

for (const [name, colors] of Object.entries(themes)) {
  assertKnownRoles(Object.keys(colors), `roles.json (${name})`);
  for (const role of Object.keys(roles)) {
    if (!colors[role]) throw new Error(`Theme "${name}" has no colour for role "${role}"`);
  }

  const path = `vscode/themes/${name}.json`;
  const current = readText(path);
  const eol = current.includes('\r\n') ? '\r\n' : '\n';
  const next = JSON.stringify(buildVscode(JSON.parse(current), colors), null, 2).replaceAll('\n', eol);

  if (next === current) {
    console.log(`up to date  ${path}`);
  } else if (check) {
    stale = true;
    console.error(`out of date ${path}`);
  } else {
    writeFileSync(new URL(path, root), next);
    console.log(`updated     ${path}`);
  }
}

if (stale) process.exit(1);
