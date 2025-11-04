# PowerShell function to get system information and save to a file with a random name
function Get-SystemInfo {
    # Get system information
    # Using Get-CimInstance instead of Get-WmiObject (deprecated)
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance -ClassName Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance -ClassName Win32_OperatingSystem).Version
        TotalPhysicalMemory = (Get-CimInstance -ClassName Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance -ClassName Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-CimInstance -ClassName Win32_Processor).Name
        TotalVisibleMemorySize = (Get-CimInstance -ClassName Win32_OperatingSystem).TotalVisibleMemorySize
        FreeSpace = (Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='C:'").FreeSpace
        LastBootUpTime = (Get-CimInstance -ClassName Win32_OperatingSystem).LastBootUpTime
        LocalDateTime = (Get-CimInstance -ClassName Win32_OperatingSystem).LocalDateTime
    }

    # Generate a random filename with timestamp
    $randomFileName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".txt"
    
    # Full file path
    $filePath = Join-Path $PWD $randomFileName

    # Convert information to string and save to file
    $systemInfo | Out-File -FilePath $filePath -Encoding UTF8

    Write-Host "System information saved to: $filePath"
    
    # Return the file path
    return $filePath
}

# Call the function
Get-SystemInfo