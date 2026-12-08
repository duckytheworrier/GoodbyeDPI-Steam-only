# GoodbyeDPI-Steam-only

🇻🇳 **Tiếng Việt** | 🇬🇧 [English version below](#english)

## Tiếng Việt

Bộ cấu hình [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) dựng sẵn cho Windows, giúp truy cập **chỉ các trang của Steam** (cửa hàng, cộng đồng, CDN) khi bị nhà mạng chặn, và **không đụng tới các trang khác**.

Chạy GoodbyeDPI cho toàn bộ lưu lượng có thể làm một số trang bị lỗi. Ví dụ, chế độ `-9` làm Shopee bị treo trên một số nhà mạng. Bộ này chỉ áp dụng cách vượt chặn cho danh sách tên miền Steam, nên các trang còn lại hoạt động bình thường.

> English version of this README is below: [jump to English](#english).

### Yêu cầu

- Windows 10/11, 64-bit
- Quyền Administrator

### Cài đặt

1. Mở trang phát hành: **[v1.0 Release](https://github.com/duckytheworrier/GoodbyeDPI-Steam-only/releases/tag/v1.0)**.
2. Ở mục **Assets**, tải file `GoodbyeDPI-Steam-only-v1.0.zip`.
3. Giải nén vào một thư mục cố định, ví dụ `C:\Tools\GoodbyeDPI-Steam-only`. Dịch vụ sẽ trỏ tới thư mục này nên đừng di chuyển nó sau khi cài.
4. Chuột phải `service_install_any_country.cmd` → **Run as administrator**.
5. Mở `https://store.steampowered.com` để kiểm tra.

Dịch vụ tự khởi động cùng Windows.

### Gỡ cài đặt

Chuột phải `service_remove.cmd` → **Run as administrator**, sau đó xoá thư mục. Nếu Windows báo dịch vụ "marked for deletion" thì khởi động lại máy.

### Thêm tên miền

Thêm mỗi tên miền một dòng vào `steam-blacklist.txt`, rồi chạy lệnh sau bằng PowerShell với quyền Administrator:

```powershell
Restart-Service GoodbyeDPI
```

### Lưu ý

- Dịch vụ chuyển hướng các truy vấn DNS sang Cloudflare (1.1.1.1), vì một số nhà mạng chặn `store.steampowered.com` và `steamcommunity.com` ngay ở tầng DNS (trả về `127.0.0.1`). Việc chuyển hướng này áp dụng cho mọi truy vấn DNS trên máy khi dịch vụ đang chạy, nhưng không thay đổi cài đặt mạng của Windows.
- Phần mềm diệt virus có thể cảnh báo `goodbyedpi.exe` hoặc `WinDivert64.sys`. Đây là hiện tượng phổ biến với công cụ can thiệp gói tin. Các file ở đây giống hệt bản phát hành chính thức 0.2.3rc3-2.
- Đây là công cụ để truy cập các trang bị mạng chặn. Hãy chắc chắn việc sử dụng hợp pháp tại nơi bạn sống.

---

## English

A pre-configured [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) setup for Windows that unblocks **Steam websites only** (store, community, CDN) and leaves every other site untouched.

Running GoodbyeDPI against all traffic can break some sites. For example, the aggressive `-9` mode made Shopee hang on some ISPs. This package limits the bypass to a Steam domain list, so the rest of your browsing is not affected.

### What's inside

| File | Purpose |
|---|---|
| `service_install_any_country.cmd` | Installs and starts the `GoodbyeDPI` Windows service (auto-start at boot) |
| `service_remove.cmd` | Stops and removes the service and the WinDivert driver |
| `steam-blacklist.txt` | Domains the bypass applies to (subdomains included), one per line |
| `x86_64/` | Unmodified GoodbyeDPI 0.2.3rc3-2 binaries and WinDivert driver (64-bit only) |
| `licenses/` | Licenses for GoodbyeDPI, WinDivert, uthash and getline |

### Requirements

- Windows 10/11, 64-bit
- Administrator rights

### Install

1. Open the release page: **[v1.0 Release](https://github.com/duckytheworrier/GoodbyeDPI-Steam-only/releases/tag/v1.0)**.
2. Under **Assets**, download `GoodbyeDPI-Steam-only-v1.0.zip`.
3. Extract it to a permanent folder, for example `C:\Tools\GoodbyeDPI-Steam-only`. The service points at this folder, so don't move it after installing.
4. Right-click `service_install_any_country.cmd` and choose **Run as administrator**.
5. Open `https://store.steampowered.com` to check that it works.

The service starts automatically at every boot.

### Uninstall

Right-click `service_remove.cmd` and choose **Run as administrator**, then delete the folder. If Windows reports a service as "marked for deletion", reboot.

### How it works

The service runs:

```
goodbyedpi.exe -9 --blacklist steam-blacklist.txt --dns-addr 1.1.1.1 --dns-port 53 --dnsv6-addr 2606:4700:4700::1111 --dnsv6-port 53
```

- `-9` and `--blacklist`: the DPI circumvention only applies to hostnames listed in `steam-blacklist.txt`.
- `--dns-addr` and `--dnsv6-addr`: redirects DNS lookups to Cloudflare (1.1.1.1). On some ISPs, `store.steampowered.com` and `steamcommunity.com` are blocked at the DNS level and resolve to `127.0.0.1`, and a DPI bypass alone can't fix that. GoodbyeDPI accepts only one IPv4 and one IPv6 resolver address, so `1.0.0.1` can't be added as a fallback.

The redirect applies to all DNS lookups on the machine while the service runs. It doesn't change your Windows network settings.

### Adding more domains

Add one domain per line to `steam-blacklist.txt` and restart the service, as administrator:

```powershell
Restart-Service GoodbyeDPI
```

The default list: `steampowered.com`, `steamcommunity.com`, `steamstatic.com`, `steamcontent.com`, `steamusercontent.com`, `steamserver.net`, `steamgames.com`, `steam-chat.com`, `steamcdn-a.akamaihd.net`, `valvesoftware.com`.

### Troubleshooting

- **Steam page still doesn't load:** flush DNS with `ipconfig /flushdns`, then check the service is running with `Get-Service GoodbyeDPI`. Add the missing domain to the blacklist if a specific Steam subdomain fails.
- **Antivirus flags `goodbyedpi.exe` or `WinDivert64.sys`:** packet-manipulation tools commonly trigger this. The binaries here are identical to the official 0.2.3rc3-2 release (SHA-256 can be compared against the upstream zip).
- **Another site breaks:** it shouldn't, since only blacklisted domains are modified. If it does, run `service_remove.cmd` and open an issue.

### Credits and licenses

This repository only repackages the official [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) release 0.2.3rc3-2 by ValdikSS (Apache-2.0) with a different launch configuration. It bundles [WinDivert](https://reqrypt.org/windivert.html) by basil00. The binaries are unmodified. See the `licenses/` folder for the full license texts.

This is a tool for accessing websites blocked by your network. Make sure its use is legal where you are.
