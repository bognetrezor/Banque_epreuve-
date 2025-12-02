[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
$outputPath = "$env:USERPROFILE\.gradle\wrapper\dists\gradle-8.9-all\gradle-8.9-all.zip"
$url = "https://services.gradle.org/distributions/gradle-8.9-all.zip"

Write-Host "Downloading Gradle 8.9 to $outputPath..."
Write-Host "This may take several minutes..."

try {
    Invoke-WebRequest -Uri $url -OutFile $outputPath -TimeoutSec 600
    Write-Host "Download completed successfully!"
} catch {
    Write-Host "Error: $_"
    exit 1
}
