---
name: arch-map
description: >-
  Generate or update a concise, modular ARCHITECTURE.md documenting a project's
  web structure, code/directory structure, core data flow, architectural invariants,
  and small single-purpose function modules so future sessions can navigate the
  codebase without re-reading every file. Use when the user asks to create or
  update an architecture doc, codebase map, or module reference using arch-map.
---

# Architecture & Module Map (`arch-map`)

Create or update `ARCHITECTURE.md` at the project root so any future agent or developer can immediately understand the project structure and locate exact functions/files without reading full source files.

## Steps

1. **Inventory the Project Structure (Read-Only Scan)**
   * List files in the project's entrypoints, server/backend, pages/routes, components, and utilities/hooks (excluding `node_modules`, `dist`, `.git`, and build caches).
   * Identify runtime & deployment modes (e.g., local dev/Express vs. serverless/Vercel, Electron vs. Web), environment variables, and URL/API routes.

2. **Extract Core Flows & Invariants**
   * Trace the main request/data flow between UI, bridges/API clients, backend handlers/proxies, and external APIs or storage.
   * Note critical "do not break" invariants (e.g., module initialization order, `vite.config` base path, lazy vs. eager imports, gitignored secret files).

3. **Write `ARCHITECTURE.md` Using These 5 Sections**
   1. **Web / Runtime Structure & Deployment Modes:** Table comparing local vs. production/serverless entrypoints, secrets, and route map.
   2. **Code & Directory Structure:** Clean ASCII tree of key folders and files with 1-line descriptions.
   3. **Core Architecture & Data Flow:** Compact Mermaid `flowchart LR` diagram + bulleted list of critical architectural invariants.
   4. **Small, Easy-to-Manage Function Modules:** Grouped markdown tables (`Module | Key Exports / Functions | Responsibility`) using only verified file paths and symbol names observed in the codebase.
   5. **Quick Edit Guide:** Short bullet list mapping common tasks ("Where to change X") to exact file paths and symbols.

4. **Verify Accuracy**
   * Confirm every file path, route, and symbol name in `ARCHITECTURE.md` exists in the current workspace.
   * Keep the file concise and scannable (target ~120–220 lines).
