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
exit 0;
}

# wget http://does-not-exist.com/fake.tar.gz

#if [ $? -ne 0 ]; then
   # echo "Error: Download failed."
   # exit 1
#fi


#while [ $# -gt 0 ]; do
#  case "$1" in 
#    "--version")
#    echo "Version 1.0"
#    ;;
#   "--app-name")
#    shift 1
#   case "$1" in
#     "Docker" | "docker") PKG_NAME="docker.io" ;;
#     "Nginx" | "ngnix") PKG_NAME="nginx" ;;
#      *) echo "Unknown App: $1"; exit 1 ;;
#   esac
#    APP_NAME="$1"
#    shift 1
#    continue
#    ;;
#   "*")     echo "Unknown option: $1"
#    ;;
#   esac
#   shift
#done


while getopts "va:h" opt; do
  case $opt in
    v)
      echo "Version 1.0"
      exit 0
      ;;
    a)
      # $OPTARG holds the value (e.g., "Docker")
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
sudo apt-get install -y $PKG_NAME
ES=$?

sudo systemctl enable --now $PKG_NAME

echo "Configuring $SERVER_HOST..." >> setup.log
get_ip

f [ ES -eq 0 ]; then
touch install.lock
fi

}

get_ip() {
PUBLIC_IP=$(curl -s https://api.ipify.org)
echo "Server Public IP is: $PUBLIC_IP" >> setup.log
}

check_status
install_app

