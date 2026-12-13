$Desktop = [Environment]::GetFolderPath("Desktop")
$Shortcut = Join-Path $Desktop "RepoVault.lnk"
if (Test-Path $Shortcut) {
  Remove-Item $Shortcut -Force
  Write-Host "RepoVault desktop shortcut removed."
} else {
  Write-Host "RepoVault desktop shortcut was not found."
}
Read-Host "Press Enter to close"
