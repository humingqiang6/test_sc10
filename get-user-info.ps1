# PowerShell script to get current user information and save to a randomly named .ps1 file
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userInfo = @{
    Name = $currentUser.Name
    UserPrincipalName = $currentUser.UserPrincipalName
    AuthenticationType = $currentUser.AuthenticationType
    IsAuthenticated = $currentUser.IsAuthenticated
    Groups = ($currentUser.Groups | ForEach-Object { $_.Translate([System.Security.Principal.NTAccount]).Value })
}

# Generate a random filename
$randomName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"
$fullPath = Join-Path $PSScriptRoot $randomName

# Create content for the output file
$fileContent = @"
# User Information - Generated on $(Get-Date)
`$userInfo = @{
    Name = "$($userInfo.Name)"
    UserPrincipalName = "$($userInfo.UserPrincipalName)"
    AuthenticationType = "$($userInfo.AuthenticationType)"
    IsAuthenticated = "$($userInfo.IsAuthenticated)"
    Groups = @($(($userInfo.Groups | ForEach-Object { "`"$($_)`"" }) -join ', '))
}

Write-Host "Current User Information:"
Write-Host "--------------------------"
Write-Host "Name: `$(`$userInfo.Name)"
Write-Host "User Principal Name: `$(`$userInfo.UserPrincipalName)"
Write-Host "Authentication Type: `$(`$userInfo.AuthenticationType)"
Write-Host "Is Authenticated: `$(`$userInfo.IsAuthenticated)"
Write-Host "Groups: `$(`$userInfo.Groups -join ', ')"

# Output the user information
`$userInfo
"@

# Write the content to the randomly named file
Set-Content -Path $fullPath -Value $fileContent

Write-Host "User information saved to: $fullPath"