
function Save-ISO-DownloadLink {
try {
Log-Message "Saving Windows 11 ISO download link..."
"<html><body><a href='$isoDownloadUrl'>Download Windows 11 ISO</a></body></html>" | Out-File -FilePath $isoDownloadPath
Log-Message "ISO download link saved to: $isoDownloadPath"
} catch {
Log-Message "Failed to save Windows 11 ISO download link."
}
}
