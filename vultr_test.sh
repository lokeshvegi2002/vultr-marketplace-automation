#!/bin/bash

# Description: Automated setup for Vultr Marketplace Apps (Docker, Nginx)
# Author: Lokesh Vegi
# Date: January 2026

usage() {
cat << EOF
Usage: ./vultr_test.sh [OPTIONS]
Options:
  -v    Show version
  -a    App name (e.g., Docker, Nginx)
  -h    Show this help message
EOF
exit 0
}

while getopts "va:h" opt; do
  case $opt in
    v)
      echo "Version 1.0"
      exit 0
      ;;
    a)
      # Capture the user's input for the log
      APP_NAME=$OPTARG
      # Map input to the correct package name
      case "$OPTARG" in
          "Docker"|"docker")  PKG_NAME="docker.io" ;;
          "Nginx"|"nginx")    PKG_NAME="nginx" ;;
          *) echo "Unknown App: $OPTARG"; exit 1 ;;
      esac
      ;;
    h)
      usage
      ;;
    \?)
      echo "Invalid option: -$OPTARG" >&2
      exit 1
      ;;
  esac
done

# Safety Check: Ensure root permissions
if [ $EUID -ne 0 ]; then
   echo "This script must be run as root."
   exit 1
fi

check_status() {
    if [ -f "install.lock" ]; then
        echo "Setup already complete"
        exit 0
    else
        echo ""
    fi
}

install_app() {
    SERVER_HOST=$(hostname)
    echo "Installing $APP_NAME..." >> setup.log

    sudo apt-get update
    
    # Run install and capture the exit code immediately
    sudo apt-get install -y $PKG_NAME
    ES=$?

    sudo systemctl enable --now $PKG_NAME

    echo "Configuring $SERVER_HOST..." >> setup.log
    get_ip

    # Check the captured exit code
    if [ $ES -eq 0 ]; then
        touch install.lock
    fi
}

get_ip() {
    PUBLIC_IP=$(curl -s https://api.ipify.org)
    echo "Server Public IP is: $PUBLIC_IP" >> setup.log
}

# Main Execution Flow
check_status
install_app
