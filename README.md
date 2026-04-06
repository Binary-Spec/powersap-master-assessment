# PowerSAP Master Assessment Script

A PowerShell-based SAP security assessment wrapper that orchestrates [PowerSAP](https://github.com/airbus-seclab/powersap) standalone scripts into a single automated assessment run with consolidated reporting.

## What It Does

Runs 30+ SAP security checks in sequence across RFC and SOAP interfaces, covering:

- **RFC Testing**: Ping, system info, component state, gateway ACL, RFC destinations with stored passwords, directory listing, table reads
- **Security Parameters**: 11 critical parameters (password policy, SNC, gateway, audit logging)
- **User Analysis**: SAP* and DDIC default account checks
- **File System**: File existence checks, file info enumeration
- **OS Command Execution**: SXPG_CALL_SYSTEM, SXPG_STEP_XPG_START
- **SOAP Variants**: All RFC checks repeated over SOAP (no SAP NW RFC SDK required), plus management console enumeration

## Prerequisites

- Windows with PowerShell 5.1+
- [PowerSAP](https://github.com/airbus-seclab/powersap) standalone scripts downloaded
- SAP NW RFC SDK (for RFC scripts) OR just use the SOAP scripts (no SDK needed)
- Valid SAP credentials

## Setup

1. Download [PowerSAP](https://github.com/airbus-seclab/powersap) and extract it
2. Edit `PowerSAP-Assessment.ps1` and set your variables:
   ```powershell
   $target  = "10.0.1.50"          # SAP host IP
   $sysnr   = "00"                  # Instance number
   $client  = "100"                 # Client number
   $user    = "YOUR_USERNAME"       # SAP username
   $passwd  = "YOUR_PASSWORD"       # SAP password
   $base    = "C:\path\to\powersap-master\Standalone"  # PowerSAP path
   $report  = "C:\path\to\output\SAP_Report.txt"       # Report output
   ```
3. Run:
   ```powershell
   .\PowerSAP-Assessment.ps1
   ```

## Output

Generates a timestamped text report at the path specified in `$report` with results from all checks. Console output is color-coded (Cyan = section headers, Red = errors).

## Disclaimer

For authorized security assessments only. Obtain written permission before testing.

## License

MIT
