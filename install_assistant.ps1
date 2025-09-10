function Install-InstallationAssistant {
try {
# Define the arguments
$arguments = "/QuietInstall /SkipEULA /Auto Upgrade /ShowProgressInTaskBarIcon"
Log-Message "Starting Windows 11 Installation Assistant with arguments: $arguments"
 
# Start the installation assistant with the defined arguments
$process = Start-Process -FilePath $installAssistantPath -ArgumentList $arguments -PassThru -NoNewWindow
 
# Immediately log the process ID after starting the process
Log-Message "Windows 11 Installation Assistant started with ID: $($process.Id)"
 
# Wait for the process to exit
$process.WaitForExit()
 
# Check if the process has exited and log the exit code
if ($process.HasExited) {
Log-Message "Windows 11 Installation Assistant process has exited with code: $($process.ExitCode)"
}
 
} catch {
Log-Message "Failed to start Windows 11 Installation Assistant. Error: $_"
}
}
