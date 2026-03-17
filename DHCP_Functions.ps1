# DHCP_Functions.ps1 - Funciones para gestión del servicio DHCP en Windows

function Install-DHCPServer {
    Write-Host "Instalando rol DHCP..."
    Install-WindowsFeature -Name DHCP -IncludeManagementTools
    Write-Host "Instalación de DHCP completada."
}

function Enable-DHCPServer {
    Write-Host "Habilitando servicio DHCP..."
    Start-Service DHCPServer
    Set-Service -Name DHCPServer -StartupType Automatic
    Write-Host "Servicio DHCP activo."
}

function Get-DHCPStatus {
    Write-Host "Estado actual del servicio DHCP:"
    Get-Service DHCPServer
}

function Set-DHCPFirewallRule {
    Write-Host "Configurando firewall para DHCP..."
    New-NetFirewallRule -Name DHCP -DisplayName 'DHCP Server' -Enabled True -Direction Inbound -Protocol UDP -Action Allow -LocalPort 67
    Write-Host "Firewall DHCP configurado."
}
