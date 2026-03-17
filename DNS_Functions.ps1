# DNS_Functions.ps1 - Funciones para gestión del servicio DNS en Windows

function Install-DNSServer {
    Write-Host "Instalando rol DNS..."
    Install-WindowsFeature -Name DNS -IncludeManagementTools
    Write-Host "Instalación de DNS completada."
}

function Enable-DNSServer {
    Write-Host "Habilitando servicio DNS..."
    Start-Service DNS
    Set-Service -Name DNS -StartupType Automatic
    Write-Host "Servicio DNS activo."
}

function Get-DNSStatus {
    Write-Host "Estado actual del servicio DNS:"
    Get-Service DNS
}

function Set-DNSFirewallRule {
    Write-Host "Configurando firewall para DNS..."
    New-NetFirewallRule -Name DNS -DisplayName 'DNS Server' -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 53
    New-NetFirewallRule -Name DNSUDP -DisplayName 'DNS Server UDP' -Enabled True -Direction Inbound -Protocol UDP -Action Allow -LocalPort 53
    Write-Host "Firewall DNS configurado."
}
