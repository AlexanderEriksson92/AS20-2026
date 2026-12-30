# Description

This exercise tests how Windows Defender detects and handles the EICAR test file.

## How to run

Run the Python script:

```powershell
python av-test.py
```

Allow PowerShell scripts to run:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

Run the PowerShell script:

```powershell
.\get-telemetry.ps1
```

## Screenshot

![dump.png](dump.png)

---

## Bonus 1 – VirusTotal Hash Lookup

The Python script `virustotal_lookup.py` checks SHA-256 hashes against the VirusTotal API.

### Requirements

Install the required Python package:

```powershell
python -m pip install requests
```

Set the VirusTotal API key as an environment variable:

```powershell
$env:VT_API_KEY = "YOUR_API_KEY"
```

### How to run

Run the script with a SHA-256 hash as an argument:

```powershell
python .\virustotal_lookup.py YOUR_SHA256_HASH
```

The script validates the hash format, queries the VirusTotal API and displays the detection statistics.

It handles HTTP status codes 200, 404, 401 and 429.

The API key is stored in an environment variable and is not included in the source code.

---

## Bonus 2 – ClamAV CI and branch ruleset

The GitHub Actions workflow `.github/workflows/malware-scan.yml` runs ClamAV on `push` and `pull_request` to `main`. It installs `clamav` and `clamav-daemon`, updates signatures with `freshclam`, and scans the repository with:

```bash
clamscan -r -i . --exclude-dir='^\.git$'
```

### Branch ruleset

The repository ruleset `Protect main` is active on the default branch. It requires changes to go through a pull request, blocks deletion and non-fast-forward pushes, and requires the `ClamAV Scan` status check to pass.

### Verification

PR #2 (`Add EICAR test file`) failed the `ClamAV Scan` check while the EICAR test file was present. After the file was removed, the check passed and the PR was merged into `main`.
