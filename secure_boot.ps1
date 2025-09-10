$SecureBoot_Status = "Not Checked"
try {
    $secureBoot = Confirm-SecureBootUEFI
    if ($secureBoot) {
        $SecureBoot_Status = "Enabled"
    } else {
        $SecureBoot_Status = "Disabled"
    }
} catch {
    if ($_.Exception -is [System.PlatformNotSupportedException] -or $_.FullyQualifiedErrorId -like "GetFWVarFailed*") {
        $SecureBoot_Status = "Incompatible"
    } else {
        $SecureBoot_Status = "Error: $($_ | Out-String)"
    }
    $SecureBoot_Status = "Error: $($_ | Out-String)"
}

Write-Output $SecureBoot_Status
