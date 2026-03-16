/**
 * Syncs canvas_ds_design_elements.json into index.css.
 * Run after updating the design tokens JSON so index.css :root stays in sync.
 *
 * Usage: node scripts/sync-design-tokens.js
 * Or:    npm run sync-tokens
 */

import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const rootDir = path.resolve(__dirname, '..');
const projectRoot = path.resolve(rootDir, '..');

const TOKENS_PATH = path.join(projectRoot, 'canvas_ds_design_elements.json');
const INDEX_CSS_PATH = path.join(rootDir, 'src', 'index.css');

// Map JSON token "name" -> CSS custom property name (without --)
const NAME_TO_CSS_VAR = {
  'Canvas/Background': 'canvas',
  'Canvas/Background Subtle': 'canvas-subtle',
  'Surface/Default': 'surface',
  'Surface/Hover': 'surface-hover',
  'Surface/Sunken': 'surface-sunken',
  'Border/Default': 'border',
  'Border/Strong': 'border-strong',
  'Text/Primary': 'text-primary',
  'Text/Secondary': 'text-secondary',
  'Text/On Primary': 'text-on-primary',
  'Accent/Primary': 'accent',
  'Accent/Primary Hover': 'accent-hover',
  'Accent/Selected Surface': 'accent-surface',
  'Link/Default': 'border-focus',
  'Semantic/Danger': 'danger',
  'Semantic/Danger Surface': 'danger-surface',
  'Semantic/Warning': 'warning',
  'Semantic/Warning Surface': 'warning-surface',
  'Semantic/Success': 'success',
  'Semantic/Success Surface': 'success-surface',
  'Focus Ring': 'border-focus', // same as Link/Default; last write wins
  'Table/Hover': 'surface-hover', // same as Surface/Hover
  'Overlay/Scrim': 'overlay-scrim',
};

// Order of CSS vars in :root (defines output order)
const VAR_ORDER = [
  'canvas',
  'canvas-subtle',
  'surface',
  'surface-hover',
  'surface-overlay',
  'surface-sunken',
  'border',
  'border-strong',
  'border-focus',
  'text-primary',
  'text-secondary',
  'text-disabled',
  'text-on-primary',
  'accent',
  'accent-hover',
  'accent-surface',
  'danger',
  'danger-surface',
  'warning',
  'warning-surface',
  'success',
  'success-surface',
  'overlay-scrim',
];

// Static tokens not in JSON (elevation, radius)
const STATIC_BLOCK = `  /* Elevation (canvas layering) */
  --elevation-1: 0 1px 2px 0 rgba(35, 31, 32, 0.12), 0 1px 3px 1px rgba(35, 31, 32, 0.08);
  --elevation-2: 0 1px 3px 0 rgba(35, 31, 32, 0.12), 0 4px 8px 3px rgba(35, 31, 32, 0.08);
  --elevation-3: 0 4px 4px -2px rgba(35, 31, 32, 0.1), 0 8px 12px 4px rgba(35, 31, 32, 0.08);
  --elevation-overlay: 0 8px 24px 4px rgba(35, 31, 32, 0.2);

  /* Radius */
  --radius-sm: 4px;
  --radius-md: 8px;
  --radius-lg: 12px;
`;

function main() {
  let json;
  try {
    json = JSON.parse(fs.readFileSync(TOKENS_PATH, 'utf8'));
  } catch (e) {
    console.error('Failed to read', TOKENS_PATH, e.message);
    process.exit(1);
  }

  const byCssVar = {};
  for (const v of json.variables || []) {
    const name = v.name;
    const cssVar = NAME_TO_CSS_VAR[name];
    const value = v.codeSyntax?.CSS;
    if (cssVar && value) byCssVar[cssVar] = value;
  }

  // Derived: surface-overlay and text-disabled
  if (byCssVar.surface) byCssVar['surface-overlay'] = byCssVar.surface;
  if (byCssVar['text-secondary']) byCssVar['text-disabled'] = byCssVar['text-secondary'];

  const lines = [
    '/* ========== Canvas DS Design Elements ==========',
    '   Generated from canvas_ds_design_elements.json. Run: npm run sync-tokens */',
    '',
    ':root {',
  ];

  for (const cssVar of VAR_ORDER) {
    const value = byCssVar[cssVar];
    if (value !== undefined) lines.push(`  --${cssVar}: ${value};`);
  }

  lines.push('');
  lines.push(STATIC_BLOCK.trim());
  lines.push('}');
  lines.push('');

  const newRootBlock = lines.join('\n');

  let indexCss;
  try {
    indexCss = fs.readFileSync(INDEX_CSS_PATH, 'utf8');
  } catch (e) {
    console.error('Failed to read', INDEX_CSS_PATH, e.message);
    process.exit(1);
  }

  const startMarker = '/* ========== Canvas DS Design Elements ==========';
  const endMarker = '/* ========== Global base ==========';
  const startIdx = indexCss.indexOf(startMarker);
  let endIdx = indexCss.indexOf(endMarker);
  if (endIdx === -1) endIdx = indexCss.indexOf('\n\n/* ========== Global base ==========');

  if (startIdx === -1 || endIdx === -1) {
    console.error('index.css: could not find Canvas DS Design Elements block (start/end markers).');
    process.exit(1);
  }

  const before = indexCss.slice(0, startIdx);
  const after = indexCss.slice(endIdx);
  const updated = before + newRootBlock + after;

  fs.writeFileSync(INDEX_CSS_PATH, updated, 'utf8');
  console.log('Updated src/index.css from canvas_ds_design_elements.json.');
}

main();
