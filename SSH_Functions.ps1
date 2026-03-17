# SSH_Functions.ps1 - Funciones para gestión del servicio SSH en Windows

function Install-SSHServer {
    Write-Host "Instalando OpenSSH Server..."
    Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
    Write-Host "Instalación completada."
}

function Enable-SSHServer {
    Write-Host "Habilitando servicio SSH..."
    Start-Service sshd
    Set-Service -Name sshd -StartupType Automatic
    Write-Host "Servicio SSH activo."
}

function Get-SSHStatus {
    Write-Host "Estado actual del servicio SSH:"
    Get-Service sshd
}

function Set-SSHFirewallRule {
    Write-Host "Configurando firewall para SSH..."
    New-NetFirewallRule -Name sshd -DisplayName 'OpenSSH Server (sshd)' -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22
    Write-Host "Firewall configurado."
}