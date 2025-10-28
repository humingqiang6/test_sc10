# User Information - Generated on $(date)
`$userInfo = @{
    Name = "$(whoami)"
    HomeDirectory = "$(eval echo ~$(whoami))"
    Shell = "$SHELL"
    CurrentDate = "$(date)"
}

Write-Host "Current User Information:"
Write-Host "--------------------------"
Write-Host "Name: `$(`$userInfo.Name)"
Write-Host "Home Directory: `$(`$userInfo.HomeDirectory)"
Write-Host "Shell: `$(`$userInfo.Shell)"
Write-Host "Generated Date: `$(`$userInfo.CurrentDate)"

# Output the user information
`$userInfo
