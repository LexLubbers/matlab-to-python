---
disable-model-invocation: true
description: Run MATLAB/Octave test files and report results
---

# /unit_test_matlab

Run a MATLAB test file using GNU Octave and report results.

## Usage

```
/unit_test_matlab matlab/<project>/test_<name>.m
```

## Workflow

1. **Verify Octave is installed**: Run `octave --version`. If not found, inform the user to run `brew install octave`.

2. **Run the test file**:
   ```bash
   cd matlab/<project> && octave --no-gui test_<name>.m
   ```
   Note: Must `cd` into the project directory so that function files are on the path.

3. **Parse output**: Look for PASS/FAIL lines in the output. Our test convention is:
   - `PASS: <test_name>` for passing tests
   - `FAIL: <test_name> - <reason>` for failing tests
   - Summary line: `X/Y tests passed`

4. **Report results**: Show each test result. If failures occur, read the relevant `.m` source files and suggest fixes.
