function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-WmiObject -Class Win32_OperatingSystem).Caption
        OSVersion = (Get-WmiObject -Class Win32_OperatingSystem).Version
        Architecture = $env:PROCESSOR_ARCHITECTURE
        TotalPhysicalMemory = (Get-WmiObject -Class Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-WmiObject -Class Win32_OperatingSystem).FreePhysicalMemory
        Cpu = (Get-WmiObject -Class Win32_Processor).Name
        LastBootTime = (Get-WmiObject -Class Win32_OperatingSystem).LastBootUpTime
        IpAddress = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object {$_.IPAddress -ne '127.0.0.1'}).IPAddress
        DiskInfo = Get-WmiObject -Class Win32_LogicalDisk | Select-Object DeviceID, Size, FreeSpace
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000).ToString("D4") + ".txt"
    
    # Converte as informações para string e salva no arquivo
    $output = ""
    foreach ($key in $systemInfo.Keys) {
        if ($key -eq "DiskInfo") {
            $output += "$key`:`n"
            foreach ($disk in $systemInfo[$key]) {
                $output += "  $($disk.DeviceID): Total: $([math]::Round($disk.Size/1GB, 2))GB, Free: $([math]::Round($disk.FreeSpace/1GB, 2))GB`n"
            }
        } else {
            $output += "$key`: $($systemInfo[$key])`n"
        }
    }
    
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    return $randomFileName
}

# Chama a função
Get-SystemInfo