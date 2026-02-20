---
disable-model-invocation: true
description: Generate and run pytest tests for a Python file
---

# /unit_test_python

Generate a pytest test file for a Python module and run it.

## Usage

```
/unit_test_python python/<project>/<file>.py
```

## Workflow

1. **Read** the specified Python file. Identify all public functions (not starting with `_`).

2. **Check for corresponding MATLAB file**: Look in `matlab/<project>/` for a matching `.m` file or `test_*.m` file to understand expected behavior and test cases.

3. **Generate test file**: Create `test_<filename>.py` in the same directory with:
   - One test function per public function
   - Use `numpy.testing.assert_allclose()` for numerical comparisons (rtol=1e-10)
   - Use `pytest.approx()` for scalar comparisons
   - Fix random seeds with `np.random.seed(42)` where randomness is involved
   - Import the module under test using: `from <filename> import <function>`

4. **Run tests**: Execute `pytest <test_file> -v` from the project root with the virtual environment active.

5. **Report results**: Show pass/fail for each test. If failures occur, analyze and suggest fixes.

## Test Categories

- **Unit tests**: Test individual functions with known inputs/outputs
- **Property tests**: Symmetry, conservation laws, boundary conditions
- **Regression tests**: Compare against MATLAB output if available
