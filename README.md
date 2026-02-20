# MATLAB-to-Python Conversion Toolkit

A demo project for onboarding MATLAB engineers to Claude Code, featuring custom slash commands for converting MATLAB to Python and a worked finite elements example.

## What This Repo Is

1. **A MATLAB example** — a 1D steady-state heat conduction FEM solver, ready to be converted to Python using Claude Code.

2. **Custom slash commands** — Claude Code skills that automate the conversion workflow:
   - `/convert_matlab_python` — Convert a MATLAB file to Python
   - `/unit_test_python` — Generate and run pytest tests for a Python file
   - `/unit_test_matlab` — Run MATLAB tests via Octave
   - `/e2e_test` — Run both MATLAB and Python versions and compare outputs
   - `/codebase_locator` — Search across both codebases

3. **Conversion reference** — A detailed checklist covering indexing, array ops, sparse matrices, plotting, and more.

---

## Getting Started with Claude Code

[Claude Code](https://docs.anthropic.com/en/docs/claude-code) is an agentic coding tool that lives in your terminal. It can read your codebase, edit files, run commands, and use the custom slash commands defined in this repo to automate MATLAB-to-Python conversion.

### Prerequisites

- An [Anthropic account](https://console.anthropic.com/) with API access, **or** a [Claude Max subscription](https://claude.ai) ($100/mo, includes Claude Code usage)
- Node.js 18+
- Python 3.11+
- GNU Octave (for running MATLAB code)

### Step 1: Install Node.js 18+

**macOS:**
```bash
brew install node
```

**Windows:**
```powershell
winget install OpenJS.NodeJS
```

**Linux (Debian/Ubuntu):**
```bash
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs
```

### Step 2: Install Claude Code

**macOS / Linux:**
```bash
npm install -g @anthropic-ai/claude-code
```

**Windows (PowerShell):**
```powershell
npm install -g @anthropic-ai/claude-code
```

### Step 3: Authenticate

```
claude login
```

This opens a browser window. Sign in with your Anthropic account or Claude Max subscription.

### Step 4: Launch Claude Code in this repo

```bash
cd matlab-to-python
claude
```

Claude Code reads the `CLAUDE.md` file for project conventions and loads the custom slash commands from `.claude/skills/`. Type `/` in the Claude Code prompt to see all available commands.

### VS Code / Cursor integration (optional)

Claude Code also works as a VS Code extension:

1. Open VS Code → Extensions → search **"Claude Code"**
2. Install the extension by Anthropic
3. Open this repo in VS Code
4. Use `Ctrl+L` (Windows/Linux) or `Cmd+L` (macOS) to open the Claude Code panel

For more details, see the [Claude Code documentation](https://docs.anthropic.com/en/docs/claude-code).

---

## Cloning and Setup

```bash
git clone <this-repo-url>
cd matlab-to-python
```

### Python environment

**macOS / Linux:**
```bash
python3.11 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

**Windows (PowerShell):**
```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

> On Windows, if `python` isn't found, install from [python.org](https://www.python.org/downloads/) or: `winget install Python.Python.3.11`

### GNU Octave (for running MATLAB code)

**macOS:**
```bash
brew install octave
```

**Windows:**
```powershell
winget install GNU.Octave
```
Or download the installer from [octave.org](https://octave.org/download).

**Linux (Debian/Ubuntu):**
```bash
sudo apt install octave
```

---

## Repository Structure

```
matlab-to-python/
├── CLAUDE.md                            # Project conventions (read by Claude Code)
├── README.md                            # This file
├── requirements.txt                     # Python dependencies
├── .gitignore
│
├── matlab/
│   └── finite-elements/
│       ├── main.m                       # FEM solver script: mesh, assemble, solve, plot
│       ├── assemble_system.m            # Sparse triplet assembly of stiffness matrix
│       ├── apply_boundary_conditions.m  # Dirichlet BC via direct elimination
│       ├── solve_system.m               # Backslash solve (K\F)
│       ├── analytical_solution.m        # Exact T(x) for comparison
│       └── test_fem.m                   # 4 tests: stiffness, symmetry, accuracy, BCs
│
├── python/
│   └── finite-elements/                 # (empty — convert using /convert_matlab_python)
│
├── scripts/
│   └── compare_outputs.py              # Helper for e2e output comparison
│
└── .claude/
    └── skills/
        ├── convert-matlab-python/
        │   ├── SKILL.md                 # /convert_matlab_python command
        │   └── conversion-checklist.md  # Detailed conversion reference
        ├── unit-test-python/
        │   └── SKILL.md                 # /unit_test_python command
        ├── unit-test-matlab/
        │   └── SKILL.md                 # /unit_test_matlab command
        ├── e2e-test/
        │   └── SKILL.md                 # /e2e_test command
        └── codebase-locator/
            └── SKILL.md                 # /codebase_locator command
```

---

## Running the MATLAB Example

Requires GNU Octave (see setup above).

**macOS / Linux:**
```bash
cd matlab/finite-elements && octave --no-gui main.m
```

**Windows (PowerShell):**
```powershell
cd matlab\finite-elements; octave --no-gui main.m
```

This solves 1D heat conduction on a rod, prints nodal temperatures vs the analytical solution, and reports the max error (~1e-14).

### Running the MATLAB tests

**macOS / Linux:**
```bash
cd matlab/finite-elements && octave --no-gui test_fem.m
```

**Windows (PowerShell):**
```powershell
cd matlab\finite-elements; octave --no-gui test_fem.m
```

Expected output: 4/4 tests passed.

---

## Running the Python Equivalent (after conversion)

**macOS / Linux:**
```bash
source .venv/bin/activate
python python/finite-elements/main.py
pytest python/finite-elements/test_fem.py -v
```

**Windows (PowerShell):**
```powershell
.venv\Scripts\Activate.ps1
python python\finite-elements\main.py
pytest python\finite-elements\test_fem.py -v
```

---

## Using the Custom Slash Commands

Start Claude Code in the repo root:

```
cd matlab-to-python
claude
```

### Converting the finite elements project

Convert each MATLAB file to Python:

```
/convert_matlab_python matlab/finite-elements/assemble_system.m
/convert_matlab_python matlab/finite-elements/apply_boundary_conditions.m
/convert_matlab_python matlab/finite-elements/solve_system.m
/convert_matlab_python matlab/finite-elements/analytical_solution.m
/convert_matlab_python matlab/finite-elements/main.m
```

Each invocation reads the MATLAB file, converts it to Python, writes it to `python/finite-elements/`, and runs tests.

### Testing after conversion

After converting files, use these slash commands to verify correctness:

**1. Run Python unit tests** — generates a pytest file and runs it:
```
/unit_test_python python/finite-elements/assemble_system.py
```

**2. Run MATLAB unit tests** — runs the original MATLAB tests via Octave:
```
/unit_test_matlab matlab/finite-elements/test_fem.m
```

**3. End-to-end comparison** — runs both MATLAB and Python versions and compares numerical output:
```
/e2e_test finite-elements
```

**4. Find functions across codebases** — locates a function in both MATLAB and Python:
```
/codebase_locator assemble_system
```

A typical workflow is: convert all files with `/convert_matlab_python`, then run `/e2e_test finite-elements` to confirm the Python output matches MATLAB.

---

## How to Add Your Own MATLAB Project

1. **Create directories:**

   **macOS / Linux:**
   ```bash
   mkdir -p matlab/my-project python/my-project
   ```

   **Windows (PowerShell):**
   ```powershell
   mkdir matlab\my-project, python\my-project
   ```

2. **Add your MATLAB files** to `matlab/my-project/`.

3. **Write MATLAB tests** as `matlab/my-project/test_*.m` using the PASS/FAIL convention (see `matlab/finite-elements/test_fem.m` for the pattern).

4. **Verify with Octave:**
   ```
   cd matlab/my-project && octave --no-gui test_my_project.m
   ```

5. **Convert with Claude Code:**
   ```
   /convert_matlab_python matlab/my-project/my_file.m
   ```

6. **Compare outputs:**
   ```
   /e2e_test my-project
   ```

---

## Conversion Philosophy

### Naming

Function and variable names are kept **identical** between MATLAB and Python. Both use `snake_case`. This makes it easy to compare implementations side-by-side.

### Library Mappings

| MATLAB | Python |
|--------|--------|
| Built-in arrays | `numpy` |
| `sparse()` | `scipy.sparse` |
| `K\F` | `scipy.sparse.linalg.spsolve()` |
| Built-in plotting | `matplotlib` |
| Custom test harness | `pytest` |

### Indexing

The most common source of conversion bugs. MATLAB is 1-based, Python is 0-based. The conversion checklist (`.claude/skills/convert-matlab-python/conversion-checklist.md`) covers all the patterns: loop ranges, array slicing, sparse matrix indices, and boundary condition application.

### Structure

Each MATLAB function file maps to one Python file. MATLAB scripts become Python files with an `if __name__ == '__main__':` guard. Imports between sibling files use `from module import function`.

---

## Troubleshooting

**Octave not found**

| Platform | Install command |
|----------|----------------|
| macOS | `brew install octave` (takes ~30 min) |
| Windows | `winget install GNU.Octave` |
| Linux | `sudo apt install octave` |

**Python packages missing**

macOS/Linux: `source .venv/bin/activate && pip install -r requirements.txt`
Windows: `.venv\Scripts\Activate.ps1; pip install -r requirements.txt`

**Import errors in Python**

Run from the repo root or the project subdirectory:
```bash
python python/finite-elements/main.py
# or
cd python/finite-elements && python main.py
```

**Numerical mismatches between MATLAB and Python**

Small differences (~1e-14) are expected due to floating-point ordering. Larger differences usually indicate an indexing bug (check 0-based vs 1-based).

**Windows path separators**

Use backslashes in PowerShell (`matlab\finite-elements\main.m`) or forward slashes in Git Bash (`matlab/finite-elements/main.m`).

**Octave vs MATLAB differences**
- Random number seeding: use `rand('state', seed)` not `rng(seed)`
- Figure saving: use `print('-dpng', 'file.png')` not `saveas()`
- Some MATLAB toolbox functions are not available in Octave
- On Windows, use `octave-cli` instead of `octave` for command-line execution
