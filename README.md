# CI/CD Run Notes

## Generated files
- .venv/: freshly created virtual environment targeting Python 3.14.2 with pip 25.3 and pytest 8.3.3 installed.
- .gitignore: ignores the virtual environment, logs, and bytecode artifacts.
- logs/test_run.log: combined output from the latest CI and CD pipeline runs.
- report.json: catalog of CI/CD issues that were discovered and addressed.

## How to re-run pipelines with the .venv
- CI: `cmd /c "cd /d ci && ..\\.venv\\Scripts\\activate.bat && ci_pipeline.bat"`
- CD: `cmd /c "cd /d cd && ..\\.venv\\Scripts\\activate.bat && cd_pipeline.bat"`

## How to view logs
- PowerShell: `Get-Content logs/test_run.log`
- cmd.exe: `type logs\test_run.log`
