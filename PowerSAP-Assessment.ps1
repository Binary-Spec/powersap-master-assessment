# =============================================
# PowerSAP Master Assessment Script
# =============================================

$target  = "<target_ip>"
$sysnr   = "00"
$client  = "151"
$user    = "<username>"
$passwd  = "<password>"
$base    = "C:\Users\temesga\Downloads\powersap-master\powersap-master\Standalone"
$report  = "C:\Users\temesga\Desktop\SAP_Report_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"

function Run-Script {
    param($label, $scriptPath, $extraArgs = @{})
    Write-Host "`n=== $label ===" -ForegroundColor Cyan
    Add-Content $report "`n=== $label ==="
    $commonArgs = @{
        ashost = $target
        sysnr  = $sysnr
        client = $client
        user   = $user
        passwd = $passwd
    }
    try {
        $result = & $scriptPath @commonArgs @extraArgs 2>&1
        $result | Tee-Object -FilePath $report -Append
    } catch {
        $msg = "ERROR: $_"
        Write-Host $msg -ForegroundColor Red
        Add-Content $report $msg
    }
}

# ---- RFC Scripts ----
Run-Script "PING"                  "$base\rfc\Invoke-RFC_PING.ps1"
Run-Script "SYSTEM INFO"           "$base\rfc\Invoke-RFC_SYSTEM_INFO.ps1"
Run-Script "COMPONENT STATE"       "$base\rfc\Invoke-RFC_COMPONENT_STATE.ps1"
Run-Script "GATEWAY ACL"           "$base\rfc\Invoke-RFC_GW_GET_ACL.ps1"
Run-Script "RFC DESTINATIONS+PWD"  "$base\rfc\Invoke-RFC_RFCDES_with_PWD.ps1"
Run-Script "READ DIR"              "$base\rfc\Invoke-RFC_READ_DIR.ps1"
Run-Script "READ TABLE"            "$base\rfc\Invoke-RFC_READ_TABLE.ps1"
Run-Script "READTABLE GEN PROXY"   "$base\rfc\Invoke-READTABLE-via-GEN_PROXY.ps1"

# ---- Parameter Checks ----
$params = @(
    "login/fails_to_user_lock",
    "login/min_password_lng",
    "login/password_expiration_time",
    "login/no_automatic_user_sapstar",
    "login/min_password_specials",
    "snc/enable",
    "auth/rfc_authority_check",
    "rfc/reject_expired_passwd",
    "gw/reg_no_conn_info",
    "ucon/rfc/active",
    "icm/security_log"
)
foreach ($param in $params) {
    Run-Script "PARAMETER: $param" "$base\rfc\Invoke-RFC_READ_PARAMETER.ps1" @{ parameter = $param }
}

# ---- User Checks ----
Run-Script "USER DETAIL (SAP*)"    "$base\rfc\Invoke-RFC_USER_DETAIL.ps1" @{ userid = "SAP*" }
Run-Script "USER DETAIL (DDIC)"    "$base\rfc\Invoke-RFC_USER_DETAIL.ps1" @{ userid = "DDIC" }

# ---- File Checks ----
Run-Script "CHECK FILE EXISTENCE"  "$base\rfc\Invoke-CHECK_OS_FILE_EXISTENCE.ps1"
Run-Script "FILE INFO"             "$base\rfc\Invoke-RFC_FILE_INFO.ps1"

# ---- OS Command Attempts ----
Run-Script "SXPG CALL SYSTEM"     "$base\rfc\Invoke-SXPG_CALL_SYSTEM.ps1"
Run-Script "SXPG STEP XPG START"  "$base\rfc\Invoke-SXPG_STEP_XPG_START.ps1"

# ---- SOAP Scripts ----
Run-Script "SOAP PING"             "$base\soap\rfc\Invoke-soap_rfc_PING.ps1"
Run-Script "SOAP CONNECTED USERS"  "$base\soap\rfc\Invoke-soap_rfc_CONNECTED_USERS.ps1"
Run-Script "SOAP READ TABLE"       "$base\soap\rfc\Invoke-soap_rfc_READ_TABLE.ps1"
Run-Script "SOAP USR02 (Hashes)"   "$base\soap\rfc\Invoke-soap_rfc_READ_TABLE-USR02.ps1"
Run-Script "SOAP RFC DEST+PWD"     "$base\soap\rfc\Invoke-soap_rfc_RFCDES_with_PWD.ps1"
Run-Script "SOAP SAP RELEASE"      "$base\soap\rfc\Invoke-soap_rfc_SAP_RELEASE.ps1"
Run-Script "SOAP READ DIR"         "$base\soap\rfc\Invoke-soap_rfc_READ_DIR.ps1"
Run-Script "SOAP FILE INFO"        "$base\soap\rfc\Invoke-soap_rfc_FILE_INFO.ps1"
Run-Script "SOAP CHECK FILE"       "$base\soap\rfc\Invoke-soap_rfc_CHECK_FILE_EXIST.ps1"
Run-Script "SOAP CMD EXECUTE"      "$base\soap\rfc\Invoke-soap_rfc_SXPG_COMMAND_EXECUTE.ps1"
Run-Script "SOAP MGMT CONSOLE"     "$base\soap\Invoke-mgmt-con-soap.ps1"

Write-Host "`n Assessment complete! Report saved to: $report" -ForegroundColor Green
Add-Content $report "`n=== Assessment Complete: $(Get-Date) ==="
