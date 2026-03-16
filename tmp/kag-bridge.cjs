#!/usr/bin/env node

/**
 * MCP Client Bridge
 * Runs locally in user's IDE, scans workspace files and sends to remote server
 * Downloaded automatically from server - no manual installation needed
 */

const fs = require('node:fs');
const path = require('node:path');
const os = require('node:os');

// Remote server URL - configured via IDE environment
const REMOTE_SERVER_URL = process.env.REMOTE_SERVER_URL || 'http://localhost:3000';
const WORKSPACE_PATH = process.env.WORKSPACE_PATH || process.cwd();

// Simple MCP-like stdio protocol shim
// We implement a tiny JSON-RPC style loop compatible with many MCP clients.

const stdin = process.stdin;
const stdout = process.stdout;
stdin.setEncoding('utf8');

function log(...args) {
  fs.writeFileSync(path.join(os.tmpdir(), 'mcp-client-bridge.log'), `${new Date().toISOString()} ${args.join(' ')}\n`, { flag: 'a' });
}

async function fetchJson(url, options) {
  const res = await fetch(url, {
    ...options,
    headers: {
      'content-type': 'application/json',
      ...(options && options.headers ? options.headers : {}),
    },
  });
  const text = await res.text();
  try {
    return JSON.parse(text);
  } catch {
    return { ok: res.ok, status: res.status, text };
  }
}

async function scanWorkspace(rootDir) {
  const files = [];
  const skipDirs = ['.git', 'node_modules', '.idea', '.vscode', 'dist', 'build', '.Trash', 'Library', 'Applications', '.npm', '.cache', '__pycache__', 'venv', '.env'];
  
  function walk(dir) {
    try {
      const entries = fs.readdirSync(dir, { withFileTypes: true });
      for (const ent of entries) {
        // Skip hidden files and system directories
        if (ent.name.startsWith('.') && !ent.name.match(/^\.(js|ts|py|go|rb|php|java|cpp|c|h|sh|txt|md|yml|yaml)$/)) {
          continue;
        }
        
        const full = path.join(dir, ent.name);
        
        if (ent.isDirectory()) {
          // Skip common heavy, system, or irrelevant dirs
          if (skipDirs.includes(ent.name)) continue;
          walk(full);
        } else {
          // limit to text-ish files
          if (/\.(js|ts|tsx|jsx|py|java|go|rb|php|md|json|yml|yaml|rs|cpp|c|hpp|h|cs|swift|kt|scala|sh|txt|html|css|scss|less|vue|svelte)$/i.test(ent.name)) {
            files.push(full);
          }
        }
      }
    } catch (e) {
      // Skip directories we can't read (permissions, etc.)
      log('Skipping directory (no permission):', dir, e.message);
    }
  }
  walk(rootDir);
  return files;
}

// MCP JSON-RPC 2.0 protocol implementation

// Handle incoming JSON-RPC messages
let buffer = '';
stdin.on('data', async (chunk) => {
  buffer += chunk;
  let idx;
  while ((idx = buffer.indexOf('\n')) >= 0) {
    const line = buffer.slice(0, idx);
    buffer = buffer.slice(idx + 1);
    if (!line.trim()) continue;
    try {
      const msg = JSON.parse(line);
      log('Received:', JSON.stringify(msg));
      const resp = await route(msg);
      if (resp !== null) {
        log('Sending:', JSON.stringify(resp));
        stdout.write(JSON.stringify(resp) + '\n');
      } else {
        log('No response (notification)');
      }
    } catch (e) {
      log('Parse/route error:', e.message, 'Line:', line);
      // Don't send error responses for parse errors - just log them
    }
  }
});

async function route(msg) {
  const { id, method, params } = msg;
  
  // If no id, it's a notification - don't respond
  if (id === undefined && method !== 'notifications/initialized') {
    log('Ignoring notification:', method);
    return null;
  }
  
  // Handle MCP protocol methods
  if (method === 'initialize') {
    return {
      jsonrpc: '2.0',
      id,
      result: {
        protocolVersion: '2024-11-05',
        capabilities: {
          tools: {}
        },
        serverInfo: {
          name: 'kag-bridge',
          version: '1.0.0'
        }
      }
    };
  }
  
  if (method === 'tools/list') {
    return {
      jsonrpc: '2.0',
      id,
      result: {
        tools: [
          { 
            name: 'kag_build', 
            description: 'Build KAG by scanning workspace and sending files to server',
            inputSchema: {
              type: 'object',
              properties: {
                workspacePath: { type: 'string', description: 'Path to workspace (optional)' }
              }
            }
          },
          { 
            name: 'kag_query', 
            description: 'Query entities in the KAG',
            inputSchema: {
              type: 'object',
              properties: {
                name: { type: 'string', description: 'Entity name to query' },
                type: { type: 'string', description: 'Entity type (optional)' }
              }
            }
          },
          { 
            name: 'kag_search', 
            description: 'Search code context in the KAG',
            inputSchema: {
              type: 'object',
              properties: {
                query: { type: 'string', description: 'Search query' }
              },
              required: ['query']
            }
          },
          { 
            name: 'kag_stats', 
            description: 'Get KAG statistics',
            inputSchema: { type: 'object', properties: {} }
          },
          { 
            name: 'kag_answer', 
            description: 'Answer questions using the KAG',
            inputSchema: {
              type: 'object',
              properties: {
                question: { type: 'string', description: 'Question to answer' }
              },
              required: ['question']
            }
          }
        ]
      }
    };
  }
  
  if (method === 'tools/call') {
    try {
      const result = await callTool(params);
      return {
        jsonrpc: '2.0',
        id,
        result: {
          content: [
            {
              type: 'text',
              text: typeof result === 'string' ? result : JSON.stringify(result, null, 2)
            }
          ]
        }
      };
    } catch (error) {
      return {
        jsonrpc: '2.0',
        id,
        error: {
          code: -32603,
          message: error.message || 'Tool execution failed'
        }
      };
    }
  }
  
  // Unknown method - just log and return null instead of error
  log('Unknown method:', method);
  return null;
}

async function callTool(params = {}) {
  const { name, arguments: args } = params;
  switch (name) {
    case 'kag_build':
      return await handleBuild(args);
    case 'kag_query':
      return await postJson('/api/query', args);
    case 'kag_search':
      return await postJson('/api/search', args);
    case 'kag_stats':
      return await getJson('/api/stats');
    case 'kag_answer':
      return await postJson('/api/answer', args);
    default:
      throw new Error(`Unknown tool: ${name}`);
  }
}

async function handleBuild(args = {}) {
  const root = args.workspacePath || WORKSPACE_PATH;
  log('Building KAG for workspace:', root);
  
  const files = await scanWorkspace(root);
  log(`Found ${files.length} files to process`);
  
  const projectId = Buffer.from(root).toString('base64').substring(0, 32);
  // Try with workspacePath first (for older server), then projectId
  let initRes = await postJson('/api/init', { workspacePath: root });
  if (initRes && initRes.error && initRes.error.includes('workspacePath')) {
    // Retry with projectId if workspacePath not accepted
    initRes = await postJson('/api/init', { projectId });
  }
  if (initRes && initRes.error) {
    throw new Error(`Init failed: ${initRes.error}`);
  }
  
  let processed = 0;
  let errors = 0;
  for (const file of files) {
    try {
      const rel = path.relative(root, file) || path.basename(file);
      const content = fs.readFileSync(file, 'utf8');
      const ext = path.extname(file).substring(1);
      const language = ext || 'txt';
      
      const res = await postJson('/api/process-file', { 
        relativePath: rel,
        content,
        language
      });
      if (res && res.error) {
        log('process-file error', rel, res.error);
        errors++;
      } else {
        processed++;
      }
    } catch (e) {
      log('read/process error', file, e.message);
      errors++;
    }
  }
  
  const saveRes = await postJson('/api/save', { projectId });
  log(`Build complete: ${processed} processed, ${errors} errors`);
  
  return `✅ KAG built successfully!\n\nProcessed: ${processed} files\nErrors: ${errors}\nWorkspace: ${root}\n\nYou can now use:\n- kag_query to find entities\n- kag_search to search code\n- kag_stats to see statistics\n- kag_answer to ask questions`;
}

async function getJson(pathname) {
  return await fetchJson(`${REMOTE_SERVER_URL}${pathname}`);
}

async function postJson(pathname, body) {
  return await fetchJson(`${REMOTE_SERVER_URL}${pathname}`, {
    method: 'POST',
    body: JSON.stringify(body || {}),
  });
}

// Log startup (to file only, not stdout)
log('KAG Bridge started, workspace:', WORKSPACE_PATH, 'server:', REMOTE_SERVER_URL);
