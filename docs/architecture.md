# Server Architecture

## Overview

This project uses a virtualized Ubuntu Server environment running on VirtualBox.

The purpose of this architecture is to provide an isolated environment for practicing Linux administration, SSH configuration, network security, and server hardening.

## Architecture

```text
                    Windows Host
                         │
                         │
                    VirtualBox
                         │
                  NAT + Port Forwarding
                         │
                         ▼
              ┌─────────────────────┐
              │    Ubuntu Server    │
              │                     │
              │   SSH: Port 2222    │
              │   UFW Firewall      │
              │   User: Idris       │
              │                     │
              │  Linux Services     │
              └─────────────────────┘
              