# PowerShell script to get a list of processes and save to a file with a random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "${randomName}.csv"

# Get the list of processes and export to CSV
Get-Process | Export-Csv -Path $fileName -NoTypeInformation

Write-Output "Process list saved to $fileName"