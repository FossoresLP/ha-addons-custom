# Home Assistant Technitium DNS Server Add-on

![Supports aarch64 Architecture][aarch64-shield] ![Supports amd64 Architecture][amd64-shield]

An open source authoritative as well as recursive DNS server that can be used for self hosting a DNS server for privacy & security.

## About

Technitium DNS Server is an open source recursive DNS server that can be used for hosting authoritative domain names as well as providing a recursive DNS service. It can be configured to block ads, phishing, and malware domains using DNS blocking lists.

## Features

- **Recursive DNS Server**: Full recursive DNS resolver with caching
- **Authoritative DNS Server**: Host your own domain names
- **DNS Blocking**: Block ads, phishing, and malware domains
- **Web Interface**: Easy-to-use web-based management interface
- **DNS-over-HTTPS**: Support for secure DNS protocols
- **DNS-over-TLS**: Encrypted DNS queries
- **Split-Horizon DNS**: Different responses based on client network
- **Conditional Forwarding**: Forward specific domains to specific servers

## Configuration

See the add-on documentation (`DOCS.md`) for all options. The options are applied on every start of the add-on, not only on the first one.

## Usage

1. Start the add-on
2. Open the web interface from the Home Assistant sidebar (you are logged in automatically)
3. Configure your DNS settings through the web interface
4. Point your devices to use your Home Assistant IP as the DNS server

## Network Configuration

The add-on runs in its own container network. The DNS port (53) and the web interface port (5380) are mapped to the host and can be changed in the add-on's network settings. Ports for DNS-over-TLS, DNS-over-QUIC and DNS-over-HTTPS are available but disabled by default. The DHCP server is not supported.

## Support

For issues specific to this Home Assistant add-on, please open an issue on the GitHub repository.

For Technitium DNS Server documentation and support, visit: https://technitium.com/dns/

[aarch64-shield]: https://img.shields.io/badge/aarch64-yes-green.svg
[amd64-shield]: https://img.shields.io/badge/amd64-yes-green.svg