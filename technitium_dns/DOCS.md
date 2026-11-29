# Configuration

## Example Configuration

```yaml
admin_password: "your-secure-password"
enable_blocking: true
enable_logging: true
ipv6_mode: Disabled
forwarders: "1.1.1.1,8.8.8.8"
forwarder_protocol: Udp
```

## How options are applied

Technitium DNS Server stores its settings in its own configuration files in the
add-on's data folder. The add-on applies the options below on **every start**
through the Technitium API, so changing them in Home Assistant and restarting
the add-on is enough. The options listed here override the matching settings
made in the Technitium web interface; everything else (zones, block lists,
apps, cache settings, ...) is managed in the web interface only.

To do this without knowing your current password, the add-on generates a new
random API token on every start and passes it to Technitium as a session for
the `admin` user. Do not delete or rename the `admin` user. On the very first
start Technitium cannot use that session yet, so the add-on logs in with the
configured (or default) password instead and restarts the server once.

## Web interface

The Technitium web interface is available directly in Home Assistant: open it
from the sidebar or with the **Open web UI** button of the add-on. You are
logged in as `admin` automatically. Only Home Assistant administrators can open
it.

The web interface is also available directly at
`http://YOUR_HOME_ASSISTANT_IP:5380`, where Technitium asks for a login. If you
only want to use it through Home Assistant, clear the port of
`5380/tcp` in the add-on's **Network** settings.

Logging in through SSO only works with direct access, not inside Home
Assistant.

## Network

The add-on runs in its own container network instead of the host network.
Clients' IP addresses are still visible to Technitium, so statistics, access
lists and "allow recursion only for private networks" keep working.

The ports can be changed in the add-on's **Network** settings. Inside the
container, the DNS server always uses port 53 and the web interface port 5380.

| Container port | Use | Default host port |
|---|---|---|
| `53/tcp`, `53/udp` | DNS | 53 |
| `5380/tcp` | Web interface (HTTP) | 5380 |
| `53443/tcp` | Web interface (HTTPS) | disabled |
| `853/tcp` | DNS-over-TLS | disabled |
| `853/udp` | DNS-over-QUIC | disabled |
| `443/tcp` | DNS-over-HTTPS | disabled |
| `80/tcp` | DNS-over-HTTP, for use behind a reverse proxy | disabled |

To use one of the encrypted protocols, enable it in the Technitium settings
and set a host port for it in the add-on's **Network** settings.

Technitium's DHCP server is not supported: it needs direct access to the local
network. Use the DHCP server of your router or a dedicated one.

## Configuration Options

### `admin_password` (Optional)
Password for the `admin` user of the web interface. If set, the add-on resets
the admin password to this value on start whenever it no longer matches. If
left empty, the password is managed in the web interface only; a new install
then uses Technitium's default password `admin`, which you should change right
away.

### `enable_blocking`
Enable DNS blocking of ads, phishing and malware domains. Default: `true`

### `enable_logging`
Enable the Technitium server log. Log entries are written to the log files and
to the add-on log. Default: `true`

### `ipv6_mode`
How the server uses IPv6 when resolving:
- `Disabled` - IPv4 only (default)
- `Enabled` - use IPv6 as well
- `Preferred` - prefer IPv6 over IPv4

### `forwarders` (Optional)
Comma-separated list of upstream DNS servers, for example `1.1.1.1,8.8.8.8` or
`cloudflare-dns.com (1.1.1.1)` for encrypted protocols. If empty, the add-on
leaves the forwarders configured in the web interface unchanged; with no
forwarders configured, Technitium works as a full recursive resolver.

### `forwarder_protocol`
Protocol used to talk to the forwarders: `Udp`, `Tcp`, `Tls`, `Https` or
`Quic`. Default: `Udp`

## Initial Setup

1. Configure the add-on with your desired settings
2. Start the add-on
3. Open the web interface from the Home Assistant sidebar
4. Configure additional DNS settings through the web interface
5. Configure your devices or router to use your Home Assistant IP as the DNS server

No other service on the Home Assistant host may use port 53.

## Security Notes

- Always use a strong password for the `admin_password` option
- The web interface is not encrypted by default - consider using a VPN or local network access only
- DNS queries will be logged if logging is enabled - be aware of privacy implications
