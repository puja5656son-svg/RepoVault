$ErrorActionPreference = "Stop"
$AppDir = Join-Path $PSScriptRoot "RepoVault"
$Html = Join-Path $AppDir "index.html"
$Icon = Join-Path $AppDir "RepoVault.ico"
if (!(Test-Path $Html)) { throw "RepoVault app files were not found. Keep the RepoVault folder beside this installer." }

$EdgeCandidates = @(
  "$env:ProgramFiles(x86)\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe"
)
$ChromeCandidates = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe"
)
$Browser = $EdgeCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (!$Browser) { $Browser = $ChromeCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1 }

$Wsh = New-Object -ComObject WScript.Shell
$Desktop = [Environment]::GetFolderPath("Desktop")
$ShortcutPath = Join-Path $Desktop "RepoVault.lnk"
$Shortcut = $Wsh.CreateShortcut($ShortcutPath)

if ($Browser) {
  $FileUri = ([System.Uri]$Html).AbsoluteUri
  $Shortcut.TargetPath = $Browser
  $Shortcut.Arguments = "--app=`"$FileUri`""
  $Shortcut.WorkingDirectory = $AppDir
} else {
  $Shortcut.TargetPath = $Html
  $Shortcut.WorkingDirectory = $AppDir
}
if (Test-Path $Icon) { $Shortcut.IconLocation = "$Icon,0" }
$Shortcut.Description = "Open your personal GitHub repository library"
$Shortcut.Save()

Write-Host ""
Write-Host "RepoVault desktop shortcut created successfully!" -ForegroundColor Green
Write-Host "Look for 'RepoVault' on your Windows desktop."
Write-Host "Double-click it to open the app."
Write-Host ""
Read-Host "Press Enter to close"
