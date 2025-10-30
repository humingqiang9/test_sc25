# PowerShell script to get list of processes and save to a file with random name
$processes = Get-Process
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".csv"
$processes | Select-Object ProcessName, Id, CPU, WorkingSet | Export-Csv -Path $randomFileName -NoTypeInformation
Write-Output "Process list saved to $randomFileName"