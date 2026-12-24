<#
.SYNOPSIS
    Audits the local Mealiva development environment (tools, Git remote, and keylogger status).
.EXAMPLE
    .\Common-Template\setup\verify_env.ps1
#>

$tools = @(
    @{ Name = 'git';     Args = @('--version') },
    @{ Name = 'python';  Args = @('--version') },
    @{ Name = 'flutter'; Args = @('--version') },
    @{ Name = 'dart';    Args = @('--version') },
    @{ Name = 'adb';     Args = @('version') },
    @{ Name = 'code';    Args = @('--version') },
    @{ Name = 'g++';     Args = @('--version') }
)

Write-Host "=== Mealiva Development Environment Audit ===" -ForegroundColor Cyan
foreach ($t in $tools) {
    $cmd = Get-Command $t.Name -ErrorAction SilentlyContinue
    if ($cmd) {
        Write-Host ("[PASS]    {0,-10} {1}" -f $t.Name, $cmd.Source) -ForegroundColor Green
    } else {
        Write-Host ("[MISSING] {0,-10} not found on PATH" -f $t.Name) -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "=== Git Remote & Identity ===" -ForegroundColor Cyan
git remote -v
$uname = git config user.name
$uemail = git config user.email
Write-Host "user.name  : $uname"
Write-Host "user.email : $uemail"

Write-Host ""
Write-Host "=== Keylogger Check ===" -ForegroundColor Cyan
$checkScript = Join-Path $PSScriptRoot 'keylogger\Windows\check.ps1'
if (Test-Path $checkScript) {
    & $checkScript
} else {
    Write-Host "[MISSING] check.ps1 not found" -ForegroundColor Yellow
}
