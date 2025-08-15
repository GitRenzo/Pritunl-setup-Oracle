#!/bin/bash
# Script to install Pritunl, MongoDB, and dependencies on Oracle Linux

set -e  # Exit immediately if a command fails

echo "Creating MongoDB repo..."
sudo tee /etc/yum.repos.d/mongodb-org.repo > /dev/null << EOF
[mongodb-org-8.0]
name=MongoDB Repository
baseurl=https://repo.mongodb.org/yum/redhat/9/mongodb-org/8.0/x86_64/
gpgcheck=1
enabled=1
gpgkey=https://pgp.mongodb.com/server-8.0.asc
EOF

echo "Creating Pritunl repo..."
sudo tee /etc/yum.repos.d/pritunl.repo > /dev/null << EOF
[pritunl]
name=Pritunl Repository
baseurl=https://repo.pritunl.com/stable/yum/oraclelinux/9/
gpgcheck=1
enabled=1
gpgkey=https://raw.githubusercontent.com/pritunl/pgp/master/pritunl_repo_pub.asc
EOF

echo "Updating system..."
sudo dnf -y update

echo "Stopping and disabling firewalld..."
sudo dnf -y remove iptables-services
sudo systemctl stop firewalld
sudo systemctl disable firewalld

echo "Installing Pritunl, OpenVPN, WireGuard, and MongoDB..."
sudo dnf -y install pritunl pritunl-openvpn wireguard-tools mongodb-org

echo "Enabling and starting services..."
sudo systemctl enable mongod pritunl
sudo systemctl start mongod pritunl

echo "Installation complete!"
