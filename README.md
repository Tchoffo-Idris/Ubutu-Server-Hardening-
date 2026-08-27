# UBUNTU SERVER HARDERNING PROJECT 🐧🔐

## Overview

This project documents my journey of installing, configuring, and hardening an Ubuntu Server running in a VirtualBox virtual machine.

The goal of this project was not only to learn about Linux server administration but also to understand the security considerations involved in deploying and maintaining a server.

Throughout this project, I decided to focus on building a securfe foundation by configuring remote administration, implementing SSH key authentication, auditing services, and also applying firewall rules.

---

## Objectives

- Install the Ubuntu Server from scratch.
- Practice Linux server administration fundamentals.
- Configure remote administration using SSH.
- Implement SSH key-based authentication.
- Harden SSH configuration.
- Configure and manage a firewall.
- Audit network services and open ports.
- Document the entire process.
- Build practical Linux administration experience.

---

## Environment

| Component               | Details                      |
| ----------------------- | ---------------------------- |
| Operating System        | Ubuntu Server                |
| Virtualization Platform | VirtualBox                   |
| Host Operating System   | Windows                      |
| Remote Access           | SSH                          |
| Firewall                | UFW (Uncomplicated Firewall) |

## Project Tasks Completed

### 1. Ubuntu Server Installation

- Created a VirtualBox virtual machine.
- Installed Ubuntu Server.
- Configured networking.
- Created an administrative user account.
- Performed initial system setup.

### 2. System Update

Updated all installed packages:

```bash
sudo apt update
sudo apt upgrade -y
```

### 3. User and Group Management

- Created and managed users.
- Worked with Linux groups.
- Assigned appropriate permissions.

---

### 4. SSH Configuration

Verified SSH service status:

```bash
sudo systemctl status ssh
```

Configured remote access through VirtualBox port forwarding.

---

### 5. SSH Key Authentication

Generated an Ed25519 key pair:

```bash
ssh-keygen -t ed25519
```

Installed the public key and verified successful key-based login.

---

### 6. SSH Hardening

Implemented security improvements including:

- Public key authentication.
- Disabled password authentication.
- Disabled root login.
- Restricted authentication attemps.
- Reduced login grace time.
- Disabled unnecessary SSH features.

Configuration validated using:

```bash
sudo sshd -t
```

---

### 7. Firewall Configuration

Configured UFW:

```bash
sudo ufw allow 2222/tcp
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw enable
```

Verified firewall status:

```bash
sudo ufw status verbose
```

---

### 8. Service and Port Auditing

Reviewed listening services:

```bash
sudo ss -tulpn
```

Audited running services:

```bash
systemctl --type=serivce --state=running
```

---

## Skills Practiced

- Linux Administration
- Ubuntu Server Management
- SSH Configuration
- SSH Key Authentication
- Firewall Management
- Network Troubleshooting
- User and Group Management
- System Monitoring
- Security Hardening

---

## Key Lessons Learned

- Installing a server(an ubuntu server) is only the first step of the journey.
- Security should be considered from the beginning.
- SSH keys are more secure than password authentication.
- Firewalls should follow a deny-by-default approach.
- Every open service should be understood and justified.

---

## Future Improvements

- Install and configure Nginx
- Deploy a Django application
- Configure PostgreSQL
- Implement automated backups
- Set up monitoring and alerting systems
- Explore intrusion detection tools
- Configure SSL/TLS certificates

---

### Author

**Tchoffo Idris**

Learning Linux Administration, Networking, and Cybersecurity through hands-on projects
