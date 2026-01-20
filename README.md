# CI/CD Project

A simple Python project with CI/CD pipeline configuration.

## Project Structure

| File/Directory | Purpose |
|----------------|---------|
| `app/main.py` | Main application code with `add_numbers` function |
| `tests/test_main.py` | Unit tests for the application |
| `requirements.txt` | Python dependencies (pytest 8.3.5) |
| `.venv/` | Python virtual environment (not tracked in Git) |
| `.gitignore` | Specifies files to exclude from version control |
| `ci/ci_pipeline.bat` | Continuous Integration pipeline script |
| `cd/cd_pipeline.bat` | Continuous Deployment pipeline script |
| `logs/test_run.log` | CI/CD test execution log |
| `report.json` | CI/CD issues and fixes documentation |

## Generated Files

### `.gitignore`
Excludes virtual environment, Python cache, logs, and IDE files from Git.

### `.venv/`
Clean Python 3.14 virtual environment with all dependencies installed.

### `logs/test_run.log`
Contains timestamped output from CI/CD pipeline execution.

### `report.json`
Documents all CI/CD problems identified and fixed, including:
- Dependency version updates
- Missing configuration files
- Environment setup issues

## How to Check Logs

View the test execution log:

```bash
# Windows (PowerShell)
Get-Content logs\test_run.log

# Windows (CMD)
type logs\test_run.log
```

The log file contains:
- Timestamp of the test run
- Python version information
- CI pipeline output (dependency installation, syntax check)
- CD pipeline output (application execution)
- Summary with pass/fail status

## Running the Pipelines

### Activate Virtual Environment
```bash
.\.venv\Scripts\activate
```

### Run CI Pipeline
```bash
cd ci
ci_pipeline.bat
```

### Run CD Pipeline
```bash
cd cd
cd_pipeline.bat
```

## Dependencies

- Python 3.14.2
- pytest 8.3.5

## CI/CD Fixes Applied

1. **requirements.txt**: Updated pytest from 8.3.3 to 8.3.5 for security and compatibility
2. **.gitignore**: Created to exclude `.venv/`, `__pycache__/`, `logs/` from version control
3. **.venv/**: Created clean virtual environment with all dependencies
4. **logs/**: Created directory for test output logging
