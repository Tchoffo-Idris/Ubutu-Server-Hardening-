# Troubleshooting Guide

This document contains common problems encountered while configuring and hardening the Ubuntu Server, along with their causes and solutions.

---

## 1. Cannot Connect to the Server Through SSH

### Symptoms

- SSH connection is refused
- Connection times out
- Unable to connect using the configured SSH port

### Possible Causes

- SSH service is not running
- Incorrect IP address
- Incorrect SSH port
- Firewall is blocking the connection
- Network configuration is incorrect

### Checks

- Verify the SSH service is running
- Verify the server IP address
- Verify SSH is listening on the configured port
- Verify the firewall allows the SSH port

### Resolution

Confirm that SSH and the firewall are configured correctly before attempting the connection again.

---

## 2. SSH Connection Works but Password Authentication Fails

### Symptoms

The server rejects password authentication.

### Possible Cause

Password authentication has been intentionally disabled as part of SSH hardening.

### Resolution

Use the configured SSH private key for authentication.

This is expected behavior when key-based authentication is enabled and password authentication is disabled.

---

## 3. SSH Key Authentication Does Not Work

### Symptoms

The server asks for a password even though an SSH key has been configured.

### Possible Causes

- Public key was not installed correctly
- Incorrect permissions on `.ssh`
- Incorrect permissions on `authorized_keys`
- Wrong private key is being used
- SSH configuration does not allow public-key authentication

### Checks

Verify:

- The public key exists in `authorized_keys`
- The private key exists on the client
- `.ssh` has appropriate permissions
- `authorized_keys` has appropriate permissions
- SSH is configured to allow public-key authentication

---

## 4. `ssh-copy-id` Is Not Available on Windows

### Symptoms

Running `ssh-copy-id` in Windows PowerShell results in a command-not-found error.

### Cause

`ssh-copy-id` is commonly available on Linux systems but is not included by default in standard Windows PowerShell.

### Resolution

The public key can be transferred manually using an SSH command or by using a Linux environment such as WSL.

---

## 5. SSH Configuration Causes a Connection Problem

### Symptoms

SSH stops accepting connections after modifying the configuration.

### Possible Cause

An incorrect setting was added to the SSH configuration file.

### Resolution

Validate the configuration before restarting SSH:

```bash
sudo sshd -t