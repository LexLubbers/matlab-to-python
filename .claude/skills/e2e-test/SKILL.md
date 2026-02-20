---
disable-model-invocation: true
description: Run both MATLAB and Python versions and compare outputs
---

# /e2e_test

Run both MATLAB (Octave) and Python versions of a project and compare their numerical outputs.

## Usage

```
/e2e_test <project-name>
```

Example: `/e2e_test finite-elements`

## Workflow

1. **Run MATLAB version**:
   ```bash
   cd matlab/<project> && octave --no-gui main.m 2>&1 | tee /tmp/matlab_output.txt
   ```

2. **Run Python version**:
   ```bash
   source .venv/bin/activate && python python/<project>/main.py 2>&1 | tee /tmp/python_output.txt
   ```

3. **Compare outputs** using `scripts/compare_outputs.py`:
   ```bash
   python scripts/compare_outputs.py /tmp/matlab_output.txt /tmp/python_output.txt
   ```

4. **Report**: Show side-by-side comparison of key numerical results. Flag any discrepancies > 1e-10.

## What to Compare

- Final numerical results (temperatures, energies, constants)
- Error metrics (max error, RMS error)
- Conservation properties (energy drift, momentum)
