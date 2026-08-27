# Ubuntu Server Hardening Checklist

## Initial Configuration

- [ ] Install Ubuntu Server
- [ ] Configure hostname
- [ ] Configure network
- [ ] Create administrative user
- [ ] Update the system
- [ ] Upgrade installed packages

## User Security

- [ ] Create required user accounts
- [ ] Review user accounts
- [ ] Review group memberships
- [ ] Review sudo privileges
- [ ] Remove unnecessary accounts
- [ ] Apply the principle of least privilege

## SSH Hardening

- [ ] Install OpenSSH Server
- [ ] Verify SSH service
- [ ] Generate Ed25519 SSH key
- [ ] Install public key
- [ ] Verify key-based authentication
- [ ] Change the default SSH port
- [ ] Disable password authentication
- [ ] Disable root login
- [ ] Restrict SSH access
- [ ] Limit authentication attempts
- [ ] Validate SSH configuration
- [ ] Test SSH access after changes

## Firewall

- [ ] Install/configure UFW
- [ ] Allow required SSH port
- [ ] Set default incoming policy to deny
- [ ] Set default outgoing policy
- [ ] Enable UFW
- [ ] Verify firewall status
- [ ] Review firewall rules
- [ ] Enable firewall logging
- [ ] Remove unnecessary firewall rules

## Network Security

- [ ] Review network interfaces
- [ ] Review IP configuration
- [ ] Review routing configuration
- [ ] Identify listening ports
- [ ] Identify services using listening ports
- [ ] Disable unnecessary network services
- [ ] Restrict unnecessary network exposure

## Service Hardening

- [ ] List running services
- [ ] Identify unnecessary services
- [ ] Disable unnecessary services
- [ ] Remove unnecessary packages
- [ ] Check for failed services
- [ ] Recheck services after configuration changes

## System Updates

- [ ] Enable automatic security updates
- [ ] Regularly check for updates
- [ ] Install security patches
- [ ] Remove obsolete packages
- [ ] Remove unnecessary dependencies

## File and Permission Security

- [ ] Review sensitive file permissions
- [ ] Secure SSH directory
- [ ] Secure `authorized_keys`
- [ ] Review world-writable files
- [ ] Review SUID files
- [ ] Review SGID files
- [ ] Protect sensitive configuration files
- [ ] Protect private keys

## Logging and Auditing

- [ ] Verify system logging
- [ ] Review authentication logs
- [ ] Review SSH logs
- [ ] Review firewall logs
- [ ] Check failed login attempts
- [ ] Check successful login activity
- [ ] Configure log rotation
- [ ] Monitor important security events

## Brute-Force Protection

- [ ] Monitor failed SSH attempts
- [ ] Configure SSH authentication limits
- [ ] Install Fail2ban
- [ ] Configure Fail2ban
- [ ] Test brute-force protection
- [ ] Review blocked addresses

## AppArmor

- [ ] Verify AppArmor is enabled
- [ ] Review active AppArmor profiles
- [ ] Review unconfined processes
- [ ] Configure required profiles
- [ ] Review AppArmor logs

## System Monitoring

- [ ] Monitor CPU usage
- [ ] Monitor memory usage
- [ ] Monitor disk usage
- [ ] Monitor system uptime
- [ ] Review running processes
- [ ] Monitor unusual resource usage

## Backup and Recovery

- [ ] Identify critical configuration files
- [ ] Configure automated backups
- [ ] Store backups separately
- [ ] Protect backup files
- [ ] Test restoration
- [ ] Document recovery procedures
- [ ] Verify backup integrity

## Security Auditing

- [ ] Install Lynis
- [ ] Perform security audit
- [ ] Review audit results
- [ ] Address high-priority findings
- [ ] Re-run security audit
- [ ] Document improvements

## Final Verification

- [ ] Verify SSH key authentication
- [ ] Verify password authentication is disabled
- [ ] Verify root SSH login is disabled
- [ ] Verify SSH port
- [ ] Verify UFW is active
- [ ] Verify firewall rules
- [ ] Review listening ports
- [ ] Review running services
- [ ] Review user privileges
- [ ] Review authentication logs
- [ ] Verify system is fully updated
- [ ] Verify backups
- [ ] Perform final security audit
- [ ] Document final configuration

## Documentation

- [ ] Document configuration changes
- [ ] Document security decisions
- [ ] Capture screenshots
- [ ] Remove sensitive information from screenshots
- [ ] Never upload private SSH keys
- [ ] Update project README
- [ ] Document lessons learned
- [ ] Document future improvements

## Project Status

- [ ] Initial setup
- [ ] SSH hardening
- [ ] Firewall hardening
- [ ] Service hardening
- [ ] User security
- [ ] Logging and auditing
- [ ] Monitoring
- [ ] Backup configuration
- [ ] Security audit
- [ ] Final verification
- [ ] Documentation completed