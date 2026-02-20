---
disable-model-invocation: true
description: Convert a MATLAB file to Python, preserving function names and structure
---

# /convert_matlab_python

Convert a MATLAB `.m` file to its Python equivalent.

## Usage

```
/convert_matlab_python matlab/<project>/<file>.m
```

## Workflow

1. **Read** the specified MATLAB file and understand its purpose, functions, and structure.

2. **Determine output path**: Mirror `matlab/` → `python/` (e.g., `matlab/finite-elements/main.m` → `python/finite-elements/main.py`).

3. **Convert** following the checklist in `.claude/skills/convert-matlab-python/conversion-checklist.md`.

4. **Write** the Python file to the output path.

5. **Run** `/unit_test_python` on the newly created file to generate and run tests.

## Rules

- Preserve all function and variable names (use snake_case in both languages).
- Each MATLAB function file → one Python file with the same base name.
- Each MATLAB script → a Python file with `if __name__ == '__main__':` block.
- Import from sibling files using relative imports: `from compute_forces import compute_forces`.
- Use `numpy`, `scipy`, and `matplotlib` as specified in CLAUDE.md.
