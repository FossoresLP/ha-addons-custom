# Configuration

## Example Configuration

```yaml
web_port: 5380
dns_port: 53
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

To do this without knowing your current password, the add-on passes a random
API token (stored in `/data/.addon_api_token`) to Technitium as a static
session for the `admin` user. Do not delete or rename the `admin` user.

## Configuration Options

### `web_port` (Required)
The HTTP port for the web administration interface. Default: `5380`

### `dns_port` (Required)
The port the DNS server listens on (TCP and UDP, all IPv4 and IPv6 addresses).
Default: `53`

Setting this replaces any custom listen addresses configured in the web
interface with `0.0.0.0:<port>` and `[::]:<port>`.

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

## Network Requirements

This add-on uses host networking mode to properly handle DNS requests on port 53. Ensure:

1. No other DNS services are running on your host system on port 53
2. Your router or firewall allows DNS traffic to your Home Assistant instance
3. You may need to configure your devices or router to use your Home Assistant IP as the DNS server

## Initial Setup

1. Configure the add-on with your desired settings
2. Start the add-on
3. Access the web interface at `http://YOUR_HOME_ASSISTANT_IP:5380`
4. Log in as `admin` with the password you configured
5. Configure additional DNS settings through the web interface

## Security Notes

- Always use a strong password for the `admin_password` option
- The web interface is not encrypted by default - consider using a VPN or local network access only
- DNS queries will be logged if logging is enabled - be aware of privacy implications
