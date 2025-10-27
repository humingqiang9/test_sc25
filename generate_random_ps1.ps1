# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    Username = $env:USERNAME
    ComputerName = $env:COMPUTERNAME
    UserDomain = $env:USERDOMAIN
}

# 获取当前用户详细信息
try {
    $userInfo = Get-LocalUser -Name $currentUserInfo.Username -ErrorAction SilentlyContinue
    if ($userInfo) {
        $currentUserInfo['FullName'] = $userInfo.FullName
        $currentUserInfo['Description'] = $userInfo.Description
        $currentUserInfo['Enabled'] = $userInfo.Enabled
        $currentUserInfo['LastLogon'] = $userInfo.LastLogon
    }
}
catch {
    Write-Host "无法获取本地用户详细信息: $_"
}

# 构建用户信息字符串
$userInfoString = @"
# 当前用户信息
# 用户名: $($currentUserInfo.Username)
# 计算机名: $($currentUserInfo.ComputerName)
# 用户域: $($currentUserInfo.UserDomain)
# 全名: $($currentUserInfo.FullName)
# 描述: $($currentUserInfo.Description)
# 启用状态: $($currentUserInfo.Enabled)
# 最后登录时间: $($currentUserInfo.LastLogon)

"@

# 生成随机的.ps1文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 1000000) + ".ps1"
$fullPath = Join-Path $PSScriptRoot $randomFileName

# 创建包含用户信息的PowerShell脚本内容
$scriptContent = @"
# 生成于: $(Get-Date)
$userInfoString

# 这里可以添加更多PowerShell代码
Write-Host "这是包含用户信息的随机命名脚本"
Write-Host "当前用户: $($currentUserInfo.Username)"
"@

# 将内容写入随机命名的.ps1文件
$scriptContent | Out-File -FilePath $fullPath -Encoding UTF8

Write-Host "PowerShell脚本已创建: $fullPath"
Write-Host "脚本内容:"
Write-Host $scriptContent