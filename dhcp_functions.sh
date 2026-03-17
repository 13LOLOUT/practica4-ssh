#!/bin/bash
# dhcp_functions.sh - Funciones para gestión del servicio DHCP

function instalar_dhcp() {
    echo "Instalando servidor DHCP..."
    apt install -y isc-dhcp-server
    echo "Instalación de DHCP completada."
}

function habilitar_dhcp() {
    echo "Habilitando servicio DHCP..."
    systemctl enable isc-dhcp-server
    systemctl start isc-dhcp-server
    echo "Servicio DHCP activo."
}

function estado_dhcp() {
    echo "Estado actual del servicio DHCP:"
    systemctl status isc-dhcp-server
}

function configurar_firewall_dhcp() {
    echo "Configurando firewall para DHCP..."
    ufw allow 67/udp
    ufw allow 68/udp
    echo "Firewall DHCP configurado."
}

