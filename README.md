# goodbyedpi-preset

> **Unofficial repackage of [ValdikSS/GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) release [0.2.3rc3-2](https://github.com/ValdikSS/GoodbyeDPI/releases/tag/0.2.3rc3). Not affiliated with or endorsed by ValdikSS. The GoodbyeDPI binaries are unmodified.**

🇻🇳 **Tiếng Việt** | 🇬🇧 [English version below](#english)

## Tiếng Việt

Bộ cấu hình [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) dựng sẵn cho Windows, chỉ áp dụng cách vượt chặn cho **một danh sách tên miền** (mặc định: Steam, LinkedIn, Medium) và **không đụng tới các trang khác**.

Chạy GoodbyeDPI cho toàn bộ lưu lượng có thể làm một số trang bị lỗi. Ví dụ, chế độ `-9` làm Shopee bị treo trên một số nhà mạng. Bộ này chỉ áp dụng cách vượt chặn cho các tên miền trong `blacklist.txt`, nên các trang còn lại hoạt động bình thường.

> English version of this README is below: [jump to English](#english).

### Yêu cầu

- Windows 10/11, 64-bit
- Quyền Administrator

### Cài đặt

1. Mở trang phát hành: **[v1.1 Release](https://github.com/duckytheworrier/goodbyedpi-preset/releases/tag/v1.1)**.
2. Ở mục **Assets**, tải file `goodbyedpi-preset-v1.1.zip`.
3. Giải nén vào một thư mục cố định, ví dụ `C:\Tools\goodbyedpi-preset`. Dịch vụ sẽ trỏ tới thư mục này nên đừng di chuyển nó sau khi cài.
4. Chuột phải `service_install_any_country.cmd` → **Run as administrator**.
5. Mở `https://store.steampowered.com` để kiểm tra.

Dịch vụ tự khởi động cùng Windows.

### Gỡ cài đặt

Chuột phải `service_remove.cmd` → **Run as administrator**, sau đó xoá thư mục. Nếu Windows báo dịch vụ "marked for deletion" thì khởi động lại máy.

### Thêm tên miền

Thêm mỗi tên miền một dòng vào `blacklist.txt`, rồi chạy lệnh sau bằng PowerShell với quyền Administrator:

```powershell
Restart-Service GoodbyeDPI
```

### Kiểm chứng file

Các file trong `x86_64/` và `licenses/` giống hệt bản phát hành chính thức [0.2.3rc3-2](https://github.com/ValdikSS/GoodbyeDPI/releases/tag/0.2.3rc3). Xem mục [Verification](#verification) bên dưới để đối chiếu SHA-256.

### Lưu ý

- Dịch vụ chuyển hướng các truy vấn DNS sang Cloudflare (1.1.1.1), vì một số nhà mạng chặn `store.steampowered.com` và `steamcommunity.com` ngay ở tầng DNS (trả về `127.0.0.1`). Việc chuyển hướng này áp dụng cho mọi truy vấn DNS trên máy khi dịch vụ đang chạy, nhưng không thay đổi cài đặt mạng của Windows.
- Đã kiểm tra thực tế trên một nhà mạng: Steam và LinkedIn truy cập được. `medium.com` còn chập chờn (có lúc trả về 403 hoặc quá thời gian chờ), nên xem đây là thử nghiệm. Kết quả có thể khác tuỳ nhà mạng.
- Phần mềm diệt virus có thể cảnh báo `goodbyedpi.exe` hoặc `WinDivert64.sys`. Đây là hiện tượng phổ biến với công cụ can thiệp gói tin.
- Đây là công cụ để truy cập các trang bị mạng chặn. Hãy chắc chắn việc sử dụng hợp pháp tại nơi bạn sống.

---

## English

A pre-configured launcher and blacklist for [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) on Windows. It applies the DPI bypass only to **a list of domains** (by default Steam, LinkedIn and Medium) and leaves every other site untouched.

Running GoodbyeDPI against all traffic can break some sites. For example, the aggressive `-9` mode made Shopee hang on some ISPs. This package limits the bypass to the domains in `blacklist.txt`, so the rest of your browsing is not affected.

### What's inside

| File | Purpose |
|---|---|
| `service_install_any_country.cmd` | Installs and starts the `GoodbyeDPI` Windows service (auto-start at boot) |
| `service_remove.cmd` | Stops and removes the service and the WinDivert driver |
| `blacklist.txt` | Domains the bypass applies to (subdomains included), one per line |
| `x86_64/` | Unmodified GoodbyeDPI 0.2.3rc3-2 binaries and WinDivert driver (64-bit only) |
| `licenses/` | Licenses for GoodbyeDPI, WinDivert, uthash and getline |
| `SHA256SUMS.txt` | SHA-256 of the bundled binaries |
| `LICENSE` | MIT license for this repository's own files (not the bundled binaries) |

### Requirements

- Windows 10/11, 64-bit
- Administrator rights

### Install

1. Open the release page: **[v1.1 Release](https://github.com/duckytheworrier/goodbyedpi-preset/releases/tag/v1.1)**.
2. Under **Assets**, download `goodbyedpi-preset-v1.1.zip`.
3. Extract it to a permanent folder, for example `C:\Tools\goodbyedpi-preset`. The service points at this folder, so don't move it after installing.
4. Right-click `service_install_any_country.cmd` and choose **Run as administrator**.
5. Open `https://store.steampowered.com` to check that it works.

The service starts automatically at every boot.

### Uninstall

Right-click `service_remove.cmd` and choose **Run as administrator**, then delete the folder. If Windows reports a service as "marked for deletion", reboot.

### How it works

The service runs:

```
goodbyedpi.exe -9 --blacklist blacklist.txt --dns-addr 1.1.1.1 --dns-port 53 --dnsv6-addr 2606:4700:4700::1111 --dnsv6-port 53
```

- `-9` and `--blacklist`: the DPI circumvention only applies to hostnames listed in `blacklist.txt`.
- `--dns-addr` and `--dnsv6-addr`: redirects DNS lookups to Cloudflare (1.1.1.1). On some ISPs, `store.steampowered.com` and `steamcommunity.com` are blocked at the DNS level and resolve to `127.0.0.1`, and a DPI bypass alone can't fix that. GoodbyeDPI accepts only one IPv4 and one IPv6 resolver address, so `1.0.0.1` can't be added as a fallback.

The redirect applies to all DNS lookups on the machine while the service runs. It doesn't change your Windows network settings.

### Default domains

`steampowered.com`, `steamcommunity.com`, `steamstatic.com`, `steamcontent.com`, `steamusercontent.com`, `steamserver.net`, `steamgames.com`, `steam-chat.com`, `steamcdn-a.akamaihd.net`, `valvesoftware.com`, `linkedin.com`, `licdn.com`, `medium.com`.

Tested on one ISP: Steam and LinkedIn load with the service running, and without it LinkedIn and Medium fail with a TCP reset during the TLS handshake. `medium.com` itself was intermittent in testing (sometimes HTTP 403 from the site's bot protection, sometimes a timeout), so treat Medium as experimental. Results depend on your ISP.

### Adding more domains

Add one domain per line to `blacklist.txt` and restart the service, as administrator:

```powershell
Restart-Service GoodbyeDPI
```

### Verification

The bundled files are byte-for-byte identical to the official GoodbyeDPI release.

- Upstream release: <https://github.com/ValdikSS/GoodbyeDPI/releases/tag/0.2.3rc3>
- Upstream asset `goodbyedpi-0.2.3rc3-2.zip` (1,084,060 bytes), SHA-256:
  `37f96b32d050dadcc930a639eba68e1ccd57ed5c04a5f77dfca908f01905a4c5`

SHA-256 of the files bundled here (also in `SHA256SUMS.txt`):

| File | SHA-256 |
|---|---|
| `x86_64/goodbyedpi.exe` | `8d412b094bb9c137ff25ba9a794d1122ecc84bb776debff6c249723a13cc31cd` |
| `x86_64/WinDivert.dll` | `6110bfa44667405179c3e15e12af1b62037e447ed59b054b19042032995e6c7e` |
| `x86_64/WinDivert64.sys` | `e69b5ba3f0cd6cfb2983e442636e7f0b342b61b15264b0328317d4559c82cf50` |

To check them yourself, run this in the extracted folder:

```powershell
Get-FileHash x86_64\goodbyedpi.exe, x86_64\WinDivert.dll, x86_64\WinDivert64.sys -Algorithm SHA256
```

Download the upstream zip, extract it, and compare its `x86_64\` files and `licenses\` files with the ones here.

### Troubleshooting

- **A listed site still doesn't load:** flush DNS with `ipconfig /flushdns`, then check the service is running with `Get-Service GoodbyeDPI`. Add the missing domain to the blacklist if a specific subdomain or CDN host fails.
- **Antivirus flags `goodbyedpi.exe` or `WinDivert64.sys`:** packet-manipulation tools commonly trigger this. Compare the hashes above with the official release.
- **Another site breaks:** it shouldn't, since only blacklisted domains are modified. If it does, run `service_remove.cmd` and open an issue.

### Credits and licenses

This repository only repackages the official [GoodbyeDPI](https://github.com/ValdikSS/GoodbyeDPI) release 0.2.3rc3-2 by ValdikSS (Apache-2.0) with a different launch configuration. It bundles [WinDivert](https://reqrypt.org/windivert.html) by basil00 (LGPL-3.0), plus uthash and getline. The binaries are unmodified and keep their original licenses, see the `licenses/` folder.

The scripts, `blacklist.txt` and this README are released under the [MIT License](LICENSE). That license does not cover the bundled third-party binaries.

This project is unofficial and not affiliated with ValdikSS or the GoodbyeDPI project. It does not use the GoodbyeDPI logo.

This is a tool for accessing websites blocked by your network. Make sure its use is legal where you are.
