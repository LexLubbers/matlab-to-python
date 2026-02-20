# CLAUDE.md - Project Conventions

## Project Overview

This repository is a MATLAB-to-Python conversion toolkit with two worked examples:
1. **Finite Elements** — 1D steady-state heat conduction solver
2. **Lennard-Jones Simulator** — 3D molecular dynamics in reduced units

MATLAB source lives under `matlab/`, Python equivalents under `python/`. Each subfolder mirrors the other.

## Naming Conventions

- **Functions and variables**: Use `snake_case` in both MATLAB and Python. Keep names identical across languages.
- **File names**: Mirror MATLAB `.m` files to `.py` files with the same base name (e.g., `compute_forces.m` → `compute_forces.py`).
- **Test files**: Prefix with `test_` (e.g., `test_fem.m`, `test_fem.py`).

## Directory Structure

```
matlab/<project>/       # MATLAB source files
python/<project>/       # Python equivalents (mirror of matlab/)
.claude/skills/         # Custom slash commands for conversion workflow
scripts/                # Helper scripts (e.g., output comparison)
```

## MATLAB / Octave Compatibility

- All MATLAB code must run in GNU Octave (`octave --no-gui`).
- Avoid MATLAB-only toolboxes. Stick to core language + sparse matrix support.
- Use `sparse(row, col, val, m, n)` for sparse assembly (works in both).
- Test with: `octave --no-gui <script>.m`

## Python Conventions

- Use `scipy.sparse.coo_matrix` for sparse assembly, `scipy.sparse.linalg.spsolve` for solving.
- Use `numpy` for numerical arrays; avoid plain Python lists for numerics.
- Use `matplotlib` for plotting; save figures to `.png` files instead of displaying.
- Use `pytest` for testing with `np.testing.assert_allclose()` for numerical comparisons.
- All Python code targets Python 3.11+ in the `.venv` virtual environment.

## Conversion Rules (MATLAB → Python)

1. **Indexing**: MATLAB is 1-based, Python is 0-based. Adjust all indices.
2. **Array creation**: `zeros(m,n)` → `np.zeros((m, n))`, `ones(m,n)` → `np.ones((m, n))`.
3. **Linear solve**: `A\b` → `scipy.sparse.linalg.spsolve(A, b)` (sparse) or `np.linalg.solve(A, b)` (dense).
4. **Element-wise ops**: `.*` → `*`, `.^` → `**`, `./` → `/` (NumPy arrays are element-wise by default).
5. **Range**: `1:n` → `range(n)` or `np.arange(n)`. Watch for off-by-one with inclusive MATLAB ranges.
6. **Modulo (PBC)**: `mod(x, L)` → `np.mod(x, L)` or `x % L`.
7. **Struct fields**: Use Python dicts or dataclasses.
8. **`fprintf`**: Use f-strings or `print()`.
9. **Random numbers**: `rand(m,n)` → `np.random.rand(m, n)`, `randn(m,n)` → `np.random.randn(m, n)`.

## Common Commands

```bash
# Activate virtual environment
source .venv/bin/activate

# Run Python tests
pytest python/finite-elements/test_fem.py -v
pytest python/simulator-lennard-jones/test_lj.py -v

# Run Python main scripts
python python/finite-elements/main.py
python python/simulator-lennard-jones/main.py

# Run MATLAB/Octave tests
octave --no-gui matlab/finite-elements/test_fem.m
octave --no-gui matlab/simulator-lennard-jones/test_lj.m

# Run MATLAB/Octave main scripts
octave --no-gui matlab/finite-elements/main.m
octave --no-gui matlab/simulator-lennard-jones/main.m
```
