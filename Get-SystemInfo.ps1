function Get-SystemInfo {
    $randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
    $outputFile = Join-Path -Path $PWD -ChildPath "$randomName.txt"
    
    $systemInfo = @{
        "Computer Name" = $env:COMPUTERNAME
        "User Name" = $env:USERNAME
        "OS Name" = (Get-WmiObject Win32_OperatingSystem).Caption
        "OS Architecture" = (Get-WmiObject Win32_OperatingSystem).OSArchitecture
        "Total Memory (GB)" = [math]::Round((Get-WmiObject Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
        "Processor" = (Get-WmiObject Win32_Processor).Name
        "BIOS Version" = (Get-WmiObject Win32_BIOS).SMBIOSBIOSVersion
        "System Up Time" = (Get-Date) - (Get-WmiObject Win32_OperatingSystem).LastBootUpTime
    }
    
    $systemInfo | Out-File -FilePath $outputFile -Encoding UTF8
    
    Write-Host "System information saved to: $outputFile"
    return $outputFile
}
