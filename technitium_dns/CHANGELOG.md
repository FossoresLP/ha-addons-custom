# Changelog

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
