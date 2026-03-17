#!/bin/bash
# main.sh - Script principal con menú de administración

source ./ssh_functions.sh
source ./dns_functions.sh
source ./dhcp_functions.sh

function mostrar_menu() {
    echo "================================"
    echo "   Administración de Servidores"
    echo "================================"
    echo "1. Instalar y configurar SSH"
    echo "2. Instalar y configurar DNS"
    echo "3. Instalar y configurar DHCP"
    echo "4. Ver estado de servicios"
    echo "5. Salir"
    echo "================================"
    echo -n "Selecciona una opción: "
}

function ver_estados() {
    estado_ssh
    estado_dns
    estado_dhcp
}

while true; do
    mostrar_menu
    read opcion
    case $opcion in
        1) verificar_root; instalar_ssh; habilitar_ssh; configurar_firewall_ssh ;;
        2) verificar_root; instalar_dns; habilitar_dns; configurar_firewall_dns ;;
        3) verificar_root; instalar_dhcp; habilitar_dhcp; configurar_firewall_dhcp ;;
        4) ver_estados ;;
        5) echo "Saliendo..."; exit 0 ;;
        *) echo "Opción no válida." ;;
    esac
done

