# Evon Test Form

This workspace contains Robot Framework tests that fill a web form using data from CSV and JSON files.

## Project Structure

```mermaid
flowchart TB
    A[Workspace root]
    A --> B[variables.py]
    A --> C[Data/]
    C --> C1[FormDetails.csv]
    C --> C2[FormDetails.Json]
    C --> C3[Fill form-evontech.txt]
    A --> D[Resources/]
    D --> D1[Fill-Form.Robot]
    D --> D2[run_tests.bat]
    A --> E[Reports/]
    A --> F[screen_recorder.py]
    A --> G[requirements.txt]
    A --> H[README.md]
```


## Setup

1. Create a Python virtual environment.
2. Install dependencies:
   ```sh
   pip install -r requirements.txt
   ```

## Running Tests

Use the provided `run_tests.bat` (Windows) to execute the suite and direct output into a dedicated `Reports` folder:

```bat
run_tests.bat
```

Alternately, run manually with:

```bat
robot --outputdir Reports Resources\Fill-Form.Robot
```

You can also target individual cases:

```bat
robot -t "Fill form with data from CSV" --outputdir Reports Resources\Fill-Form.Robot
robot -t "Fill form with data from JSON" --outputdir Reports Resources\Fill-Form.Robot
```

### Cookie control

The banner can be handled in three ways (priority order):

1. Pass a Robot variable on the command line using `-v` (`Accept` or `Decline`).
2. Set the `COOKIES` environment variable before running.
3. Otherwise the keyword defaults to `Accept`.

Examples:

```powershell
# command-line variable takes precedence
robot -v COOKIES:Decline --outputdir Reports Resources\Fill-Form.Robot

# or use environment variable
$env:COOKIES='Accept'
robot --outputdir Reports Resources\Fill-Form.Robot
```

If neither is set, `Accept` is assumed automatically.

(You can still target individual cases as shown earlier.)

## Reporting

The `Reports` directory will contain `output.xml`, `log.html`, and `report.html` for each run.  Keep this folder under version control if you want to archive results, or add it to `.gitignore` if not.
