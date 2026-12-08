# GoodbyeDPI-Steam-only

A pre-configured [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) setup for Windows that unblocks **Steam websites only** (store, community, CDN) and leaves every other site untouched.

Running GoodbyeDPI against all traffic can break some sites. For example, the aggressive `-9` mode made Shopee hang on some ISPs. This package limits the bypass to a Steam domain list, so the rest of your browsing is not affected.

## What's inside

| File | Purpose |
|---|---|
| `service_install_any_country.cmd` | Installs and starts the `GoodbyeDPI` Windows service (auto-start at boot) |
| `service_remove.cmd` | Stops and removes the service and the WinDivert driver |
| `steam-blacklist.txt` | Domains the bypass applies to (subdomains included), one per line |
| `x86_64/` | Unmodified GoodbyeDPI 0.2.3rc3-2 binaries and WinDivert driver (64-bit only) |
| `licenses/` | Licenses for GoodbyeDPI, WinDivert, uthash and getline |

## Requirements

- Windows 10/11, 64-bit
- Administrator rights

## Install

1. Download the latest release zip and extract it somewhere permanent, for example `D:\code\goodbyedpi-steam-only`. The service points at this folder, so don't move it afterwards.
2. Right-click `service_install_any_country.cmd` and choose **Run as administrator**.
3. Open `https://store.steampowered.com`.

The service starts automatically at every boot.

## Uninstall

Right-click `service_remove.cmd` and choose **Run as administrator**, then delete the folder. If Windows reports a service as "marked for deletion", reboot.

## How it works

The service runs:

```
goodbyedpi.exe -9 --blacklist steam-blacklist.txt --dns-addr 1.1.1.1 --dns-port 53 --dnsv6-addr 2606:4700:4700::1111 --dnsv6-port 53
```

- `-9` and `--blacklist`: the DPI circumvention only applies to hostnames listed in `steam-blacklist.txt`.
- `--dns-addr` and `--dnsv6-addr`: redirects DNS lookups to Cloudflare (1.1.1.1). On some ISPs, `store.steampowered.com` and `steamcommunity.com` are blocked at the DNS level and resolve to `127.0.0.1`, and a DPI bypass alone can't fix that. GoodbyeDPI accepts only one IPv4 and one IPv6 resolver address, so `1.0.0.1` can't be added as a fallback.

The redirect applies to all DNS lookups on the machine while the service runs. It doesn't change your Windows network settings.

## Adding more domains

Add one domain per line to `steam-blacklist.txt` and restart the service, as administrator:

```powershell
Restart-Service GoodbyeDPI
```

The default list: `steampowered.com`, `steamcommunity.com`, `steamstatic.com`, `steamcontent.com`, `steamusercontent.com`, `steamserver.net`, `steamgames.com`, `steam-chat.com`, `steamcdn-a.akamaihd.net`, `valvesoftware.com`.

## Troubleshooting

- **Steam page still doesn't load:** flush DNS with `ipconfig /flushdns`, then check the service is running with `Get-Service GoodbyeDPI`. Add the missing domain to the blacklist if a specific Steam subdomain fails.
- **Antivirus flags `goodbyedpi.exe` or `WinDivert64.sys`:** packet-manipulation tools commonly trigger this. The binaries here are identical to the official 0.2.3rc3-2 release (SHA-256 can be compared against the upstream zip).
- **Another site breaks:** it shouldn't, since only blacklisted domains are modified. If it does, run `service_remove.cmd` and open an issue.

## Credits and licenses

This repository only repackages the official [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) release 0.2.3rc3-2 by ValdikSS (Apache-2.0) with a different launch configuration. It bundles [WinDivert](https://reqrypt.org/windivert.html) by basil00. The binaries are unmodified. See the `licenses/` folder for the full license texts.

This is a tool for accessing websites blocked by your network. Make sure its use is legal where you are.
