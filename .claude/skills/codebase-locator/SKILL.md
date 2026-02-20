---
disable-model-invocation: false
description: Search and map functions across MATLAB and Python codebases
---

# /codebase_locator

Search across `matlab/` and `python/` directories to find functions, files, and their relationships.

## Usage

```
/codebase_locator <search_term>
```

## Capabilities

1. **Find function definitions**: Search for where a function is defined in both MATLAB and Python.
   - MATLAB: `function ... = <name>(...)` in `.m` files
   - Python: `def <name>(...)` in `.py` files

2. **Map mirror files**: Show the correspondence between MATLAB and Python files.
   - `matlab/<project>/<file>.m` ↔ `python/<project>/<file>.py`
   - Highlight files that exist in one language but not the other (unconverted files).

3. **Find function usage**: Search for where a function is called across all files.

4. **List project structure**: Show all files in a project with their function inventories.

## Output Format

When reporting results, always show:
- File path
- Line number
- Whether it's a definition or a call
- The corresponding file in the other language (if it exists)
