#!/bin/bash

SCRIPT_DIR="$(dirname "$0")"
pause() { read -p "Press Enter to continue..."; }

monitor_menu() {
    while true; do
        clear
        echo "===== SYSTEM MONITORING ====="
        echo "1. System Health Check"
        echo "2. User Audit"
        echo "3. Back"
        read -p "Choose: " choice
        case $choice in
            1) bash "$SCRIPT_DIR/system_health_check.sh"; pause ;;
            2) bash "$SCRIPT_DIR/user_audit.sh"; pause ;;
            3) break ;;
            *) echo "Invalid"; pause ;;
        esac
    done
}

service_menu() {
    while true; do
        clear
        echo "===== SERVICE MANAGEMENT ====="
        echo "1. Check Service"
        echo "2. Auto Restart Service"
        echo "3. Back"
        read -p "Choose: " choice
        case $choice in
            1) read -p "Service name: " svc
               bash "$SCRIPT_DIR/service_monitor.sh" "$svc"; pause ;;
            2) read -p "Service name: " svc
               bash "$SCRIPT_DIR/auto_restart_service.sh" "$svc"; pause ;;
            3) break ;;
            *) echo "Invalid"; pause ;;
        esac
    done
}

network_menu() {
    while true; do
        clear
        echo "===== NETWORK TOOLS ====="
        echo "1. Network Check"
        echo "2. Port Check"
        echo "3. Back"
        read -p "Choose: " choice
        case $choice in
            1) read -p "Host: " host
               bash "$SCRIPT_DIR/network_check.sh" "$host"; pause ;;
            2) read -p "Port: " port
               bash "$SCRIPT_DIR/port_check.sh" "$port"; pause ;;
            3) break ;;
            *) echo "Invalid"; pause ;;
        esac
    done
}

automation_menu() {
    while true; do
        clear
        echo "===== BACKUP & AUTOMATION ====="
        echo "1. Backup Script"
        echo "2. Disk Cleanup"
        echo "3. Back"
        read -p "Choose: " choice
        case $choice in
            1) read -p "Source dir: " src
               read -p "Destination dir: " dest
               bash "$SCRIPT_DIR/backup_script.sh" "$src" "$dest"; pause ;;
            2) bash "$SCRIPT_DIR/disk_cleanup.sh"; pause ;;
            3) break ;;
            *) echo "Invalid"; pause ;;
        esac
    done
}

log_menu() {
    while true; do
        clear
        echo "===== LOG & ANALYSIS ====="
        echo "1. Log Analyzer"
        echo "2. Back"
        read -p "Choose: " choice
        case $choice in
            1) read -p "Log file path: " file
               bash "$SCRIPT_DIR/log_analyzer.sh" "$file"; pause ;;
            2) break ;;
            *) echo "Invalid"; pause ;;
        esac
    done
}

while true; do
    clear
    echo "===================================="
    echo "         MYSYSADMIN TOOLKIT         "
    echo "===================================="
    echo "1. System Monitoring"
    echo "2. Service Management"
    echo "3. Network Tools"
    echo "4. Backup & Automation"
    echo "5. Log & Analysis"
    echo "6. Exit"
    read -p "Choose option: " choice
    case $choice in
        1) monitor_menu ;;
        2) service_menu ;;
        3) network_menu ;;
        4) automation_menu ;;
        5) log_menu ;;
        6) exit 0 ;;
        *) echo "Invalid option"; pause ;;
    esac
done
