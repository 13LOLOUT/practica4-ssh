#!/bin/bash
# dns_functions.sh - Funciones para gestión del servicio DNS

function instalar_dns() {
    echo "Instalando BIND9..."
    apt install -y bind9 bind9utils bind9-doc
    echo "Instalación de DNS completada."
}

function habilitar_dns() {
    echo "Habilitando servicio DNS..."
    systemctl enable bind9
    systemctl start bind9
    echo "Servicio DNS activo."
}

function estado_dns() {
    echo "Estado actual del servicio DNS:"
    systemctl status bind9
}

function configurar_firewall_dns() {
    echo "Configurando firewall para DNS..."
    ufw allow 53/tcp
    ufw allow 53/udp
    echo "Firewall DNS configurado."
}

