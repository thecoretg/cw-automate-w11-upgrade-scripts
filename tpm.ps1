$TPM_2_Status = "Not Checked"
try {
    $tpm = Get-WmiObject -Namespace "Root\CIMv2\Security\MicrosoftTpm" -Class Win32_Tpm
    if ($tpm.SpecVersion -like "2.0*") {
        $TPM_2_Status = "True" 
    } else {
        $TPM_2_Status = "False"
    }
} catch {
    $TPM_2_Status = "Error: $($_ | Out-String)"
}

Write-Output $TPM_2_Status
