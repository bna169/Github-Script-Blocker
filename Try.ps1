# IPv4 (questi funzionano)
$ipv4 = @(
    "185.199.108.133",
    "185.199.109.133",
    "185.199.110.133",
    "185.199.111.133"
)

Write-Host "Creazione regola firewall IPv4..." -ForegroundColor Yellow

# Blocca solo IPv4 (più affidabile)
New-NetFirewallRule -DisplayName "Blocca raw.githubusercontent.com" `
    -Direction Outbound `
    -Program "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" `
    -Action Block `
    -RemoteAddress "185.199.108.133,185.199.109.133,185.199.110.133,185.199.111.133"

Write-Host "✓ Regola firewall IPv4 creata!" -ForegroundColor Green
