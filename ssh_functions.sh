#!/bin/bash
# ssh_functions.sh - Funciones para gestión del servicio SSH

function verificar_root() {
    if [ "$EUID" -ne 0 ]; then
        echo "Este script requiere permisos de root."
        exit 1
    fi
}

function instalar_ssh() {
    echo "Instalando OpenSSH Server..."
    apt install -y openssh-server
    echo "Instalación completada."
}

function habilitar_ssh() {
    echo "Habilitando servicio SSH..."
    systemctl enable ssh
    systemctl start ssh
    echo "Servicio SSH activo."
}

function estado_ssh() {
    echo "Estado actual del servicio SSH:"
    systemctl status ssh
}

function configurar_firewall_ssh() {
    echo "Configurando firewall para SSH..."
    ufw allow ssh
    ufw enable
    echo "Firewall configurado."
}
