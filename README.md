# Claude-Opus-4.5 Project

A simple Python project demonstrating CI/CD pipeline execution.

## Project Structure

```
├── app/
│   ├── __init__.py
│   └── main.py              # Main application with add_numbers function
├── ci/
│   └── ci_pipeline.bat      # Continuous Integration pipeline script
├── cd/
│   └── cd_pipeline.bat      # Continuous Deployment pipeline script
├── tests/
│   └── test_main.py         # Unit tests for main.py
├── logs/
│   └── test_run.log         # CI/CD test execution results
├── .venv/                   # Python virtual environment (not tracked in git)
├── .gitignore               # Git ignore rules
├── requirements.txt         # Python dependencies
├── report.json              # CI/CD fixes documentation
└── README.md                # This file
```

## Generated Files Overview

| File | Purpose |
|------|---------|
| `.venv/` | Clean Python virtual environment with all dependencies installed |
| `.gitignore` | Excludes `.venv/`, logs, cache files, and IDE settings from version control |
| `logs/test_run.log` | Contains output from CI and CD pipeline executions |
| `report.json` | Documents all CI/CD issues identified and fixed |
| `README.md` | Project documentation and usage guide |

## Requirements

- Python 3.14+
- pip 25.0+

## Setup

1. Create and activate virtual environment:
   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

2. Install dependencies:
   ```powershell
   pip install -r requirements.txt
   ```

## Running CI/CD Pipelines

### CI Pipeline
```powershell
cd ci
.\ci_pipeline.bat
```

### CD Pipeline
```powershell
cd cd
.\cd_pipeline.bat
```

## Checking Logs

To view the CI/CD test execution results:

```powershell
# View entire log
Get-Content logs\test_run.log

# Or using type command
type logs\test_run.log

# View last 20 lines
Get-Content logs\test_run.log -Tail 20
```

### Log File Location
- **Path**: `logs/test_run.log`
- **Contents**: Combined output from both CI and CD pipeline executions
- **Format**: Plain text with timestamped entries showing:
  - Dependency installation status
  - Syntax check results
  - Application execution output
  - Pass/fail status for each pipeline

## CI/CD Fixes Applied

See [report.json](report.json) for detailed documentation of all fixes:

1. **CI-001**: Updated pytest from 8.3.3 to >=8.3.5 for Python 3.14 compatibility
2. **CI-002**: Created .gitignore to exclude virtual environment from version control
3. **CI-003**: Created logs directory for storing test execution results

## Running Tests

```powershell
.\.venv\Scripts\pytest.exe tests/
```
