$ipv4 = @(
    "185.199.108.133",
    "185.199.109.133",
    "185.199.110.133",
    "185.199.111.133"
)

$ipv6 = @(
    "2606:50c0:8000::154",
    "2606:50c0:8001::154",
    "2606:50c0:8002::154",
    "2606:50c0:8003::154"
)

Write-Host "Creazione regole firewall..." -ForegroundColor Yellow

New-NetFirewallRule -DisplayName "Blocca raw.githubusercontent.com (IPv4)" `
    -Direction Outbound `
    -Program "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" `
    -Action Block `
    -RemoteAddress ($ipv4 -join ",")

New-NetFirewallRule -DisplayName "Blocca raw.githubusercontent.com (IPv6)" `
    -Direction Outbound `
    -Program "C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe" `
    -Action Block `
    -RemoteAddress ($ipv6 -join ",")

Write-Host "`n✓ Regole firewall create con successo!" -ForegroundColor Green
Write-Host "`nTesta ora lo script malevolo - dovrebbe fallire!" -ForegroundColor Cyan