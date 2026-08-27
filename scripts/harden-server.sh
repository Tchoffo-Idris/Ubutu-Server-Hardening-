#!/bin/bash


# UBUNTU SERVER HARDENING SCRIPT
#
# Purpose:
#   Apply basic security hardening to an Ubuntu Server. 
#
# IMPORTANT:
#   Review every setting before running this script.
#   Test SSH key authentication before disabling passwords.
#   Keep an existing SSH/local console session open while
#   making SSH and firewall changes to avoid lockout.
#
#
# Exit if a command fails.
set -e

# ------------------------------------------------------------
# 1. Check for root privileges
# ------------------------------------------------------------

if [ "$EUID" -ne 0 ]; then
    echo "Please run this script with sudo."
    exit 1
fi

echo "Starting Ubuntu Server hardening..."

# ------------------------------------------------------------
# 2. Update the system
# ------------------------------------------------------------
# Keeping packages updated helps protect the server against
# vulnerabilities that have already been patched.

echo "Updating system packages..."

apt update
apt upgrade -y

# ------------------------------------------------------------
# 3. Install UFW
# ------------------------------------------------------------
# UFW provides a simpler interface for managing the Linux
# firewall and helps control incoming network connections.

echo "Installing UFW..."

apt install ufw -y

# ------------------------------------------------------------
# 4. Configure UFW defaults
# ------------------------------------------------------------
# Deny incoming connections by default.
# Allow outgoing connections so the server can communicate
# with external services when required.

echo "Configuring firewall defaults..."

ufw default deny incoming
ufw default allow outgoing

# ------------------------------------------------------------
# 5. Allow SSH
# ------------------------------------------------------------
# SSH has been configured to use port 2222 in this project.
#
# IMPORTANT:
# Make sure SSH is actually listening on port 2222 before
# enabling the firewall.

echo "Allowing SSH on port 2222..."

ufw allow 2222/tcp

# ------------------------------------------------------------
# 6. Enable UFW
# ------------------------------------------------------------
# This activates the firewall using the rules configured above.

echo "Enabling firewall..."

ufw --force enable

# ------------------------------------------------------------
# 7. Configure SSH hardening
# ------------------------------------------------------------
# The following settings improve SSH security by:
#   - Using a non-default port
#   - Enabling public-key authentication
#   - Disabling password authentication
#   - Preventing direct root login
#
# IMPORTANT:
# Verify that SSH key authentication already works before
# disabling password authentication.

SSH_CONFIG="/etc/ssh/sshd_config"

echo "Backing up SSH configuration..."

cp "$SSH_CONFIG" "${SSH_CONFIG}.backup"

echo "Applying SSH hardening..."

# Change SSH port.
sed -i 's/^#\?Port .*/Port 2222/' "$SSH_CONFIG"

# Enable public-key authentication.
sed -i 's/^#\?PubkeyAuthentication .*/PubkeyAuthentication yes/' "$SSH_CONFIG"

# Disable password authentication.
sed -i 's/^#\?PasswordAuthentication .*/PasswordAuthentication no/' "$SSH_CONFIG"

# Disable keyboard-interactive authentication.
sed -i 's/^#\?KbdInteractiveAuthentication .*/KbdInteractiveAuthentication no/' "$SSH_CONFIG"

# Disable direct root login.
sed -i 's/^#\?PermitRootLogin .*/PermitRootLogin no/' "$SSH_CONFIG"

# Prevent empty passwords.
sed -i 's/^#\?PermitEmptyPasswords .*/PermitEmptyPasswords no/' "$SSH_CONFIG"

# Limit authentication attempts.
sed -i 's/^#\?MaxAuthTries .*/MaxAuthTries 3/' "$SSH_CONFIG"

# ------------------------------------------------------------
# 8. Validate SSH configuration
# ------------------------------------------------------------
# sshd -t checks the configuration syntax.
# This is important because an invalid SSH configuration can
# prevent the SSH service from starting.

echo "Validating SSH configuration..."

sshd -t

echo "SSH configuration is valid."

# ------------------------------------------------------------
# 9. Restart SSH
# ------------------------------------------------------------
# Apply the new SSH configuration.

echo "Restarting SSH service..."

systemctl restart ssh

# ------------------------------------------------------------
# 10. Secure SSH directory permissions
# ------------------------------------------------------------
# Restrict access to the user's SSH configuration and
# authorized public keys.

if [ -d "/home/Idris/.ssh" ]; then
    chmod 700 "/home/Idris/.ssh"

    if [ -f "/home/Idris/.ssh/authorized_keys" ]; then
        chmod 600 "/home/Idris/.ssh/authorized_keys"
        chown -R Idris:Idris "/home/Idris/.ssh"
    fi
fi

# ------------------------------------------------------------
# 11. Enable automatic security updates
# ------------------------------------------------------------
# unattended-upgrades can automatically install available
# security updates.

echo "Installing automatic security updates..."

apt install unattended-upgrades -y

dpkg-reconfigure -f noninteractive unattended-upgrades

# ------------------------------------------------------------
# 12. Display final status
# ------------------------------------------------------------

echo ""
echo "============================================================"
echo "Hardening process completed."
echo "============================================================"

echo ""
echo "SSH service status:"
systemctl --no-pager status ssh | head -n 10

echo ""
echo "Firewall status:"
ufw status verbose

echo ""
echo "Listening ports:"
ss -tulpn

echo ""
echo "System hardening completed successfully."
echo ""
echo "IMPORTANT:"
echo "Test SSH key authentication before closing your current"
echo "session. SSH should now be available on port 2222."