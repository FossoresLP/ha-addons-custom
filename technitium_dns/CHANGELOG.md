# Changelog

## 15.6.2.3

### Fixed
- Web interface in Home Assistant showing "refused to connect": Technitium forbids being shown in a frame. For ingress only, the add-on now allows framing by the Home Assistant page; direct access keeps Technitium's headers.
- Ingress now reaches Technitium over a Unix socket, so it keeps working when Technitium redirects HTTP to HTTPS for direct access

## 15.6.2.2

### Fixed
- Web interface unreachable (502 Bad Gateway in Home Assistant) after updating when its port had been changed in the Technitium settings. The add-on now finds the port Technitium listens on and moves it back to 5380.
- The web interface is also set to listen on all addresses inside the add-on. If it still cannot be reached, for example because it was bound to an address of the host, its settings are reset once (a backup is kept in the config folder).

## 15.6.2.1

### Changed
- The add-on no longer uses host networking. DNS (53) and the web interface (5380) are mapped to the host; ports for DNS-over-TLS/QUIC/HTTPS and the HTTPS web interface are available and disabled by default. Change host ports in the add-on's network settings.
- A new API token is generated on every start instead of being kept in `/data`

### Added
- The web interface is available in Home Assistant through ingress, logged in automatically

### Removed
- `web_port` and `dns_port`, replaced by the add-on's network settings. If you had changed them, set the same ports in the network settings.
- Support for Technitium's DHCP server, which needs host networking

## 15.6.2

### Changed
- Updated Technitium DNS Server from 14.3.0 to 15.6.2 (see the [upstream changelog](https://github.com/TechnitiumSoftware/DnsServer/blob/master/CHANGELOG.md))
- Switched to the .NET 10 runtime required by Technitium 15, base image updated to Alpine 3.24
- Add-on options are now applied on every start through the Technitium API instead of only on the first start
- `dns_port` is now actually applied (previously it was ignored)
- `enable_logging` now controls the Technitium server log, which is also written to the add-on log
- `admin_password` is optional; if set, it is re-applied whenever the admin password no longer matches
- `forwarders` is optional; if empty, the forwarders configured in the web interface are kept
- Fixed the server being started twice (once by s6 and once as container command)

### Removed
- `admin_user` and `log_level`, which had no effect
- `prefer_ipv6`, replaced by `ipv6_mode` (`Disabled`, `Enabled`, `Preferred`)
- `HttpsJson` forwarder protocol, which Technitium no longer supports; `Quic` was added
