# Main.ps1 - Script principal con menú de administración Windows

. .\SSH_Functions.ps1
. .\DNS_Functions.ps1
. .\DHCP_Functions.ps1

function Show-Menu {
    Write-Host "================================"
    Write-Host "   Administración de Servidores"
    Write-Host "================================"
    Write-Host "1. Instalar y configurar SSH"
    Write-Host "2. Instalar y configurar DNS"
    Write-Host "3. Instalar y configurar DHCP"
    Write-Host "4. Ver estado de servicios"
    Write-Host "5. Salir"
    Write-Host "================================"
    Write-Host -NoNewline "Selecciona una opción: "
}

function Show-AllStatus {
    Get-SSHStatus
    Get-DNSStatus
    Get-DHCPStatus
}

do {
    Show-Menu
    $opcion = Read-Host
    switch ($opcion) {
        "1" { Install-SSHServer; Enable-SSHServer; Set-SSHFirewallRule }
        "2" { Install-DNSServer; Enable-DNSServer; Set-DNSFirewallRule }
        "3" { Install-DHCPServer; Enable-DHCPServer; Set-DHCPFirewallRule }
        "4" { Show-AllStatus }
        "5" { Write-Host "Saliendo..."; exit }
        default { Write-Host "Opción no válida." }
    }
} while ($opcion -ne "5")
