#!/bin/bash

# 获取当前用户信息并创建随机命名的PowerShell脚本文件

# 生成随机文件名
random_number=$(($RANDOM % 99999))
random_filename="UserInfo_${random_number}.ps1"

# 获取当前用户信息
current_user=$(whoami)
current_home=$(eval echo ~${current_user})
current_shell=$SHELL
current_date=$(date)

# 创建PowerShell脚本内容
cat > "/workspace/$random_filename" << 'EOF'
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
EOF

echo "PowerShell script with user information created: /workspace/$random_filename"