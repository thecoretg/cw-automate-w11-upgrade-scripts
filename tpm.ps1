$TPM_2_Status = "Not Checked"
try {
    $tpm = Get-WmiObject -Namespace "Root\CIMv2\Security\MicrosoftTpm" -Class Win32_Tpm -ErrorAction Stop
    if ($tpm -and $tpm.SpecVersion -like "2.0*") {
        $TPM_2_Status = "True"
    } else {
        $TPM_2_Status = "False"
    }
} catch {
    if ($_.Exception.Message -like "*Invalid namespace*") {
        # No TPM at all
        $TPM_2_Status = "False"
    } else {
        $TPM_2_Status = "Error: $($_ | Out-String)"
    }
}

Write-Output $TPM_2_Status
