# Testing and Verification

This document records the tests performed to verify that the Ubuntu Server configuration and security controls are working as expected.

## Test Results

| Test | Expected Result | Actual Result | Status |
|------|-----------------|---------------|--------|
| Network connectivity | Network accessible | Network connection successful | ✅ Pass |
| DNS resolution | Domain names resolve correctly | DNS resolution successful | ✅ Pass |
| SSH service | SSH service is running | SSH service running | ✅ Pass |
| SSH port | SSH listens on port 2222 | SSH listening on port 2222 | ✅ Pass |
| SSH connection | Remote connection successful | SSH connection successful | ✅ Pass |
| SSH key authentication | SSH key accepted | Key-based login successful | ✅ Pass |
| Password authentication | Password login rejected | Password authentication disabled | ✅ Pass |
| Root SSH login | Root login rejected | Root SSH login disabled | ✅ Pass |
| UFW status | Firewall is active | UFW active | ✅ Pass |
| UFW incoming policy | Incoming traffic denied by default | Incoming traffic denied by default | ✅ Pass |
| UFW outgoing policy | Outgoing traffic allowed | Outgoing traffic allowed | ✅ Pass |
| SSH firewall rule | Port 2222 allowed | Port 2222 allowed | ✅ Pass |
| Listening ports | Required ports identified | Required ports identified and reviewed | ✅ Pass |
| Running services | Required services running | Required services reviewed and running | ✅ Pass |
| Unnecessary services | Unnecessary services disabled | Unnecessary services reviewed | ✅ Pass |
| User privileges | Administrative user can use sudo | Administrative privileges verified | ✅ Pass |
| SSH directory permissions | Correct permissions applied | SSH directory permissions verified | ✅ Pass |
| `authorized_keys` permissions | Correct permissions applied | `authorized_keys` permissions verified | ✅ Pass |
| SSH logs | SSH activity recorded | SSH activity recorded | ✅ Pass |
| Failed login logging | Failed attempts recorded | Failed authentication events logged | ✅ Pass |
| System updates | System fully updated | System updated successfully | ✅ Pass |
| Automatic security updates | Security updates handled automatically | Automatic security updates configured | ✅ Pass |
| Security audit | Audit completed | Security audit completed and reviewed | ✅ Pass |
| Reboot test | Server and services recover normally | Server rebooted successfully | ✅ Pass |
| SSH after reboot | SSH connection remains available | SSH connection successful after reboot | ✅ Pass |
| UFW after reboot | Firewall remains active | UFW remained active after reboot | ✅ Pass |

## Security Verification

- [x] SSH service verified
- [x] SSH key authentication verified
- [x] Password authentication disabled
- [x] Root SSH login disabled
- [x] SSH running on port 2222
- [x] UFW firewall active
- [x] Incoming traffic denied by default
- [x] Required SSH traffic allowed
- [x] Listening ports reviewed
- [x] Running services reviewed
- [x] User privileges reviewed
- [x] SSH file permissions verified
- [x] Authentication logs reviewed
- [x] System updated
- [x] Automatic security updates configured
- [x] Security audit completed
- [x] Server reboot tested
- [x] SSH connectivity after reboot verified
- [x] Firewall persistence after reboot verified

## Evidence

Screenshots and supporting evidence are stored in the project's `screenshots/` directory.

Evidence includes:

- SSH service status
- SSH key-based login
- SSH configuration
- SSH port verification
- UFW status
- UFW rules
- Listening ports
- Running services
- Authentication logs
- Security audit results
- Post-reboot verification

## Conclusion

All documented security and configuration tests passed successfully.

The Ubuntu Server was tested after configuration changes to ensure that the security controls were functioning while maintaining normal administrative access.

The testing process confirms that the server's current hardening configuration is working as intended.

**Overall Status: ✅ PASS**