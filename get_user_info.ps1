# 获取当前用户信息的PowerShell脚本

# 获取当前用户名
$username = $env:USERNAME
$computername = $env:COMPUTERNAME
$userdomain = $env:USERDOMAIN

# 获取当前用户详细信息
$userInfo = Get-LocalUser -Name $username

# 创建包含用户信息的输出
$output = @"
当前用户信息:
用户名: $username
计算机名: $computername
用户域: $userdomain
全名: $($userInfo.FullName)
描述: $($userInfo.Description)
启用状态: $($userInfo.Enabled)
最后登录时间: $($userInfo.LastLogon)
"@

# 输出到控制台
Write-Host $output

# 生成随机文件名
$randomName = "UserInfo_" + (Get-Random -Maximum 100000) + ".txt"
$randomName = Join-Path $PSScriptRoot $randomName

# 将用户信息保存到随机命名的文件中
$output | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomName"