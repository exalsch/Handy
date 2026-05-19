# Handy command-mode hook (Windows / PowerShell).
#
# Install: copy this file to
#   %APPDATA%\com.pais.handy\hooks\command.ps1
# Handy pipes the spoken transcript to this script on stdin. Handy ignores
# whatever the script writes to stdout — the script owns all side effects.

$transcript = [Console]::In.ReadToEnd().Trim()
if (-not $transcript) { exit 0 }

# Example: forward the transcript to an AI agent. Replace with your own tool.
# The result is shown as a desktop notification rather than typed.
$reply = $transcript | claude -p 2>$null

if ($reply) {
    [System.Reflection.Assembly]::LoadWithPartialName('System.Windows.Forms') | Out-Null
    $notify = New-Object System.Windows.Forms.NotifyIcon
    $notify.Icon = [System.Drawing.SystemIcons]::Information
    $notify.Visible = $true
    $notify.ShowBalloonTip(8000, 'Handy command', $reply, 'Info')
    Start-Sleep -Seconds 9
    $notify.Dispose()
}
exit 0
