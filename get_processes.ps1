# PowerShell script to get list of processes and save to a file with random name

# Generate a random file name
$randomName = [System.IO.Path]::GetRandomFileName() + ".txt"
$filePath = Join-Path $PWD $randomName

# Get the list of processes and export to the randomly named file
Get-Process | Out-File -FilePath $filePath

Write-Host "Process list saved to: $filePath"