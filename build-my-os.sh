#!/bin/bash
# Run on Debian 13:  sudo bash build-my-os.sh
set -e
[ "$(id -u)" = 0 ] || { echo "Run with sudo"; exit 1; }

apt-get update
apt-get install -y live-build

mkdir -p ~/my-os && cd ~/my-os
lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --iso-volume "Simorgh2" \
  --bootappend-live "boot=live components quiet splash locales=fa_IR.UTF-8 keyboard-layouts=us,ir timezone=Asia/Tehran"

cat > config/package-lists/myos.list.chroot <<'LIST'
task-xfce-desktop
locales-all
fonts-noto-core
firmware-linux
firmware-iwlwifi
firmware-realtek
firmware-amd-graphics
firmware-atheros
firmware-intel-graphics
firmware-sof-signed
firmware-nvidia-gsp
intel-microcode
amd64-microcode
network-manager-gnome
firefox-esr
firefox-esr-l10n-fa
chromium
chromium-l10n
ristretto
gnome-weather
gnome-calendar
gnome-software
vlc
calamares
calamares-settings-debian
fonts-vazirmatn
fonts-noto-cjk
fonts-noto-color-emoji
firefox-esr-l10n-ar
firefox-esr-l10n-fr
firefox-esr-l10n-es-es
firefox-esr-l10n-de
firefox-esr-l10n-ru
firefox-esr-l10n-zh-cn
firefox-esr-l10n-ja
firefox-esr-l10n-pt-pt
firefox-esr-l10n-pt-br
firefox-esr-l10n-ko
firefox-esr-l10n-ur
firefox-esr-l10n-tr
libreoffice-l10n-fa
libreoffice-l10n-ar
libreoffice-l10n-fr
libreoffice-l10n-es
libreoffice-l10n-de
libreoffice-l10n-ru
libreoffice-l10n-zh-cn
libreoffice-l10n-ja
libreoffice-l10n-pt
libreoffice-l10n-ko
libreoffice-l10n-tr
fcitx5
fcitx5-chinese-addons
fcitx5-mozc
fcitx5-hangul
im-config
plymouth
plymouth-themes
librsvg2-bin
os-prober
python3
pulseaudio-utils
kdeconnect
gnome-calls
python3-gi
gir1.2-gtk-3.0
picom
xfconf
openvpn
network-manager-openvpn-gnome
wireguard
network-manager-openconnect-gnome
dbus-bin
gnome-session-canberra
libcanberra-gtk3-module
alsa-utils
gvfs
gvfs-backends
guvcview
gthumb
v4l-utils
zenity
libnotify-bin
bluetooth
bluez
blueman
firefox-esr-l10n-it
firefox-esr-l10n-hi-in
firefox-esr-l10n-nl
firefox-esr-l10n-pl
firefox-esr-l10n-sv-se
firefox-esr-l10n-id
firefox-esr-l10n-uk
firefox-esr-l10n-vi
firefox-esr-l10n-th
firefox-esr-l10n-he
firefox-esr-l10n-el
libreoffice-l10n-it
libreoffice-l10n-hi
libreoffice-l10n-nl
libreoffice-l10n-pl
libreoffice-l10n-sv
libreoffice-l10n-id
libreoffice-l10n-uk
libreoffice-l10n-vi
libreoffice-l10n-th
libreoffice-l10n-he
libreoffice-l10n-el
gamemode
conky-std
gnome-calculator
gnome-clocks
gnome-maps
xfce4-notes-plugin
LIST

mkdir -p config/includes.chroot/etc/fonts
cat > config/includes.chroot/etc/fonts/local.conf <<'FONT'
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
<fontconfig>
  <alias binding="strong"><family>sans-serif</family><prefer><family>Vazirmatn</family></prefer></alias>
</fontconfig>
FONT

mkdir -p config/includes.chroot/usr/share/backgrounds config/hooks/normal
cat > config/includes.chroot/usr/share/backgrounds/simorgh.svg <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080" viewBox="0 0 1920 1080">
<defs><linearGradient id="sky" x1="0" y1="0" x2="0" y2="1">
<stop offset="0" stop-color="#14213D"/><stop offset="0.65" stop-color="#1F6F78"/><stop offset="1" stop-color="#F2A65A"/>
</linearGradient></defs>
<rect width="1920" height="1080" fill="url(#sky)"/>
<circle cx="1420" cy="300" r="90" fill="#FFE8B0"/>
<g fill="#FFFFFF"><circle cx="220" cy="140" r="3"/><circle cx="520" cy="260" r="2"/><circle cx="780" cy="110" r="3"/><circle cx="1100" cy="220" r="2"/><circle cx="1720" cy="130" r="3"/></g>
<path d="M0 900 L420 700 L700 820 L1060 480 L1140 500 L1500 840 L1700 760 L1920 880 V1080 H0Z" fill="#26355D"/>
<path d="M1060 480 L1140 500 L1230 585 L1165 565 L1120 605 L1075 555 L990 545Z" fill="#EAF2F8"/>
<path d="M0 980 Q480 860 960 970 T1920 950 V1080 H0Z" fill="#0F1A30"/>
</svg>
SVG
cat > config/hooks/normal/9000-wallpaper.hook.chroot <<'HOOK'
#!/bin/sh
set -e
link=/usr/share/images/desktop-base/desktop-background
file=/usr/share/backgrounds/simorgh.svg
update-alternatives --install $link desktop-background $file 100
update-alternatives --set desktop-background $file
HOOK
chmod +x config/hooks/normal/9000-wallpaper.hook.chroot

T=config/includes.chroot/usr/share/plymouth/themes/simorgh
mkdir -p $T config/includes.chroot/etc/default/grub.d config/hooks/normal
cat > $T/logo.svg <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 108 108" width="1024" height="1024" xmlns:c2pa="http://c2pa.org/manifest"><path fill="#14213D" d="M54,4a50,50 0,1 0,0.1 0z"/><path fill="#FFE8B0" d="M54,19a8,8 0,1 0,0.1 0z"/><path fill="#3DD6C6" d="M54,58C45,40 30,32 13,35C22,40 24,44 25,48C27,47 30,47 33,49C30,51 30,53 31,56C35,54 39,55 41,57C39,59 39,61 40,63C45,61 50,63 54,68Z"/><path fill="#3DD6C6" d="M54,58C63,40 78,32 95,35C86,40 84,44 83,48C81,47 78,47 75,49C78,51 78,53 77,56C73,54 69,55 67,57C69,59 69,61 68,63C63,61 58,63 54,68Z"/><path fill="#F2A65A" d="M54,36C60,36 61,42 58,45L65,46L58,49C62,59 60,68 54,76C48,68 46,59 50,49C47,42 49,36 54,36Z"/><path fill="#F2A65A" d="M54,72C50,82 44,88 34,90C46,92 52,88 54,82C56,88 62,92 74,90C64,88 58,82 54,72Z"/><metadata><c2pa:manifest>AAAWgmp1bWIAAAAeanVtZGMycGEAEQAQgAAAqgA4m3EDYzJwYQAAABZcanVtYgAAAEdqdW1kYzJtYQARABCAAACqADibcQN1cm46YzJwYTozZmVlYWQ0NS00Mjg1LTRlODktYTIzNi1kNDhhMDlhODY3OGYAAAADl2p1bWIAAAApanVtZGMyYXMAEQAQgAAAqgA4m3EDYzJwYS5hc3NlcnRpb25zAAAAALxqdW1iAAAARGp1bWRjYm9yABEAEIAAAKoAOJtxE2MycGEuaW5ncmVkaWVudC52MwAAAAAYYzJzaNCsGTiygNzyR1txcxPAeS4AAABwY2JvcqNpZGM6Zm9ybWF0bWltYWdlL3N2Zyt4bWxqaW5zdGFuY2VJRHgseG1wOmlpZDo4YTk2NTJkZi1lMWUwLTRiOTMtYmVlNi1kNzNhMWJlMmRjZmFscmVsYXRpb25zaGlwaHBhcmVudE9mAAAB4mp1bWIAAABBanVtZGNib3IAEQAQgAAAqgA4m3ETYzJwYS5hY3Rpb25zLnYyAAAAABhjMnNogdinLmewc2HoLXhjfw4OrAAAAZljYm9yomdhY3Rpb25zgqJmYWN0aW9ua2MycGEub3BlbmVkanBhcmFtZXRlcnOha2luZ3JlZGllbnRzgaJjdXJseC1zZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmluZ3JlZGllbnQudjNkaGFzaFggtiXCVwAHo4NmxtLCZ89IybkEhircnExft2xHg9hoEU+kZmFjdGlvbngdY29tLmFudGhyb3BpYy5jbGF1ZGUucHJvdmlkZWRqcGFyYW1ldGVyc6F4H2NvbS5hbnRocm9waWMub3JpZ2luLWNvbmZpZGVuY2VndW5rbm93bmtkZXNjcmlwdGlvbnhmQ2xhdWRlIHByb3ZpZGVkIHRoaXMgZmlsZSBhdCB0aGUgcmVxdWVzdCBvZiBhIHVzZXIgYW5kIG1heSBoYXZlIGNyZWF0ZWQgb3IgbW9kaWZpZWQgdGhlIGZpbGUgY29udGVudHMubXNvZnR3YXJlQWdlbnShZG5hbWVmQ2xhdWRlcmFsbEFjdGlvbnNJbmNsdWRlZPUAAADIanVtYgAAAEBqdW1kY2JvcgARABCAAACqADibcRNjMnBhLmhhc2guZGF0YQAAAAAYYzJzaKta8z3UfuG0bJCXamYLuy8AAACAY2JvcqVjYWxnZnNoYTI1NmNwYWRMAAAAAAAAAAAAAAAAZGhhc2hYIEMp7H9z6wKYLLoMpEggkbs5jF+h7YCcCZBqRnJO+noAZG5hbWVuanVtYmYgbWFuaWZlc3RqZXhjbHVzaW9uc4GiZXN0YXJ0GQMdZmxlbmd0aBkeBAAAAj5qdW1iAAAAJ2p1bWRjMmNsABEAEIAAAKoAOJtxA2MycGEuY2xhaW0udjIAAAACD2Nib3KlY2FsZ2ZzaGEyNTZpc2lnbmF0dXJleE1zZWxmI2p1bWJmPS9jMnBhL3VybjpjMnBhOjNmZWVhZDQ1LTQyODUtNGU4OS1hMjM2LWQ0OGEwOWE4Njc4Zi9jMnBhLnNpZ25hdHVyZWppbnN0YW5jZUlEeCx4bXA6aWlkOjVjNDNhZWQ4LThlZGMtNGJkMS1iMzk3LTMyNGM2MTM0NzVmZXJjcmVhdGVkX2Fzc2VydGlvbnODomN1cmx4LXNlbGYjanVtYmY9YzJwYS5hc3NlcnRpb25zL2MycGEuaW5ncmVkaWVudC52M2RoYXNoWCC2JcJXAAejg2bG0sJnz0jJuQSGKtycTF+3bEeD2GgRT6JjdXJseCpzZWxmI2p1bWJmPWMycGEuYXNzZXJ0aW9ucy9jMnBhLmFjdGlvbnMudjJkaGFzaFggMPBGpQkF3npQgiVDZrQ6Xnl92Eoj8N2wKBXhY9+dEpaiY3VybHgpc2VsZiNqdW1iZj1jMnBhLmFzc2VydGlvbnMvYzJwYS5oYXNoLmRhdGFkaGFzaFggMmJMdFMk70L+kvlvGxMa1ygS6P51UXEJC2lx/uw5kEZ0Y2xhaW1fZ2VuZXJhdG9yX2luZm+jZG5hbWVvQW50aHJvcGljIEZpbGVzZ3ZlcnNpb25lMS4wLjBrc3BlY1ZlcnNpb25lMi40LjAAABA4anVtYgAAAChqdW1kYzJjcwARABCAAACqADibcQNjMnBhLnNpZ25hdHVyZQAAABAIY2JvctKEWQISogEmGCFZAgowggIGMIIBjaADAgECAhRA5aAK7sI50L64g/oGQgU9Z1UTADAKBggqhkjOPQQDAzBJMRcwFQYDVQQKEw5BbnRocm9waWMsIFBCQzEuMCwGA1UEAxMlQW50aHJvcGljIENvbnRlbnQgQ3JlZGVudGlhbHMgUm9vdCBDQTAeFw0yNjA4MDcxODQzNTZaFw0yODA4MDYxOTQzNTZaMEQxFzAVBgNVBAoTDkFudGhyb3BpYywgUEJDMSkwJwYDVQQDEyBBbnRocm9waWMgQ2xhdWRlIENvbnRlbnQgU2lnbmluZzBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABJh6CmvLUBgFFNU0vUKlOVtE6djd17L5SuwX0LemFisBM3dkd/3cyjxFA3Qo5S46fX0/ihY0VZ7mfb9KF703t5OjWDBWMA4GA1UdDwEB/wQEAwIHgDAVBgNVHSUEDjAMBgorBgEEAYPoXgIBMAwGA1UdEwEB/wQCMAAwHwYDVR0jBBgwFoAUzlHiBIFOZFsj+OPEz5o+nMHXXMIwCgYIKoZIzj0EAwMDZwAwZAIwMXMdFJ4BetLLVY7ORuE9noqbbAZOZn/aArXyTwFAZfKrPzxF2vPoJNf1+UCdg1XGAjBwX1zd9WGqYkqmL5SFqw1QySjr1zJfpJM9+1rdDwSPLMOPOjKuiXjoU/pUUeG9RwmhY3BhZFkNngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPZYQNTbiZcRzSUT1Sw26WkVGA5gRt0vY9bb2RYrcl8f5nsqp8UrEmUbE6LDYCiacTMNg6ZOJ1Dk5tOlg+GZy16bfkw=</c2pa:manifest></metadata></svg>
SVG
cat > $T/simorgh.plymouth <<'P'
[Plymouth Theme]
Name=Simorgh
ModuleName=script

[script]
ImageDir=/usr/share/plymouth/themes/simorgh
ScriptFile=/usr/share/plymouth/themes/simorgh/simorgh.script
P
cat > $T/simorgh.script <<'S'
Window.SetBackgroundTopColor(0.08, 0.13, 0.24);
Window.SetBackgroundBottomColor(0.06, 0.10, 0.19);
logo = Image("logo.png");
sprite = Sprite(logo);
sprite.SetX(Window.GetWidth() / 2 - logo.GetWidth() / 2);
sprite.SetY(Window.GetHeight() / 2 - logo.GetHeight() / 2);
S
echo 'GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"' > config/includes.chroot/etc/default/grub.d/simorgh.cfg
echo 'GRUB_DISABLE_OS_PROBER=false' >> config/includes.chroot/etc/default/grub.d/simorgh.cfg
cat > config/hooks/normal/9100-bootlogo.hook.chroot <<'HOOK'
#!/bin/sh
set -e
T=/usr/share/plymouth/themes/simorgh
rsvg-convert -w 320 -h 320 $T/logo.svg -o $T/logo.png
plymouth-set-default-theme simorgh
update-initramfs -u
HOOK
chmod +x config/hooks/normal/9100-bootlogo.hook.chroot

mkdir -p config/includes.chroot/usr/share/sounds config/includes.chroot/etc/xdg/autostart config/hooks/normal
cat > config/hooks/normal/9200-sound.hook.chroot <<'HOOK'
#!/bin/sh
set -e
python3 - /usr/share/sounds/simorgh-startup.wav <<'PY'
import wave, math, struct, sys
r = 44100
buf = [0.0] * int(r * 2.6)
for i, f in enumerate([392.0, 523.25, 659.25, 783.99]):
    start = int(i * 0.22 * r)
    for n in range(start, len(buf)):
        t = (n - start) / r
        env = min(1, t / 0.02) * math.exp(-2.2 * t) * min(1, (len(buf) - n) / 2000)
        buf[n] += 0.22 * env * (math.sin(2*math.pi*f*t) + 0.3*math.sin(4*math.pi*f*t))
w = wave.open(sys.argv[1], 'wb')
w.setnchannels(1); w.setsampwidth(2); w.setframerate(r)
w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, x)) * 32767)) for x in buf))
w.close()
PY
HOOK
chmod +x config/hooks/normal/9200-sound.hook.chroot
cat > config/includes.chroot/etc/xdg/autostart/simorgh-sound.desktop <<'D'
[Desktop Entry]
Type=Application
Name=Simorgh Startup Sound
Exec=sh -c "sleep 2; paplay /usr/share/sounds/simorgh-signin.wav"
D

mkdir -p config/includes.chroot/usr/local/bin config/includes.chroot/etc/xdg/autostart
cat > config/includes.chroot/usr/local/bin/simorgh-island <<'ISLAND'
#!/usr/bin/env python3
import datetime as dt, glob, sys

def jalali(d):
    gm, gd, gy = d.month, d.day, d.year
    cum = [0,31,59,90,120,151,181,212,243,273,304,334]
    y2 = gy + 1 if gm > 2 else gy
    days = 355666 + 365*gy + (y2+3)//4 - (y2+99)//100 + (y2+399)//400 + gd + cum[gm-1]
    jy = -1595 + 33*(days//12053); days %= 12053
    jy += 4*(days//1461); days %= 1461
    if days > 365:
        jy += (days-1)//365; days = (days-1) % 365
    if days < 186: return jy, 1 + days//31, 1 + days % 31
    return jy, 7 + (days-186)//30, 1 + (days-186) % 30

def hijri(d):  # tabular calendar, may differ by a day from moon sighting
    days = d.toordinal() - dt.date(622, 7, 19).toordinal()
    y = (30*days + 10646) // 10631
    start = lambda y, m: 354*(y-1) + (3+11*y)//30 + (59*(m-1)+1)//2
    m = max(m for m in range(1, 13) if start(y, m) <= days)
    return y, m, days - start(y, m) + 1

FA = str.maketrans('0123456789', '۰۱۲۳۴۵۶۷۸۹')
J = 'فروردین اردیبهشت خرداد تیر مرداد شهریور مهر آبان آذر دی بهمن اسفند'.split()
H = 'محرم|صفر|ربیع‌الاول|ربیع‌الثانی|جمادی‌الاول|جمادی‌الثانی|رجب|شعبان|رمضان|شوال|ذی‌القعده|ذی‌الحجه'.split('|')
W = 'دوشنبه سه‌شنبه چهارشنبه پنجشنبه جمعه شنبه یکشنبه'.split()

def dates(d):
    jy, jm, jd = jalali(d); hy, hm, hd = hijri(d)
    return [f'{W[d.weekday()]} {jd} {J[jm-1]} {jy}'.translate(FA),
            f'{hd} {H[hm-1]} {hy}'.translate(FA), d.strftime('%d %B %Y')]

if '--test' in sys.argv:
    print(*dates(dt.date(2026, 12, 29)), sep='\n'); sys.exit()

import gi
gi.require_version('Gtk', '3.0')
from gi.repository import Gtk, Gdk, GLib

win = Gtk.Window(decorated=False, skip_taskbar_hint=True, skip_pager_hint=True)
win.set_keep_above(True); win.stick(); win.set_opacity(0.75); win.set_accept_focus(False)
button = Gtk.Button()
label = Gtk.Label(justify=Gtk.Justification.CENTER)
button.add(label); win.add(button)
css = Gtk.CssProvider()
css.load_from_data(b'window{background:#000} button{background:#000;border:0;box-shadow:none;padding:3px 24px} label{color:#fff}')
Gtk.StyleContext.add_provider_for_screen(Gdk.Screen.get_default(), css, 600)
expanded = False

def update(*_):
    now = dt.datetime.now()
    text = now.strftime('%H:%M').translate(FA)
    if expanded:
        text += '\n' + '\n'.join(dates(now.date()))
        for f in glob.glob('/sys/class/power_supply/BAT*/capacity'):
            with open(f) as h: text += '\n' + f'باتری {h.read().strip()}٪'.translate(FA)
    label.set_text(text)
    win.resize(1, 1)
    GLib.idle_add(place)
    return True

def place():
    display = Gdk.Display.get_default()
    g = (display.get_primary_monitor() or display.get_monitor(0)).get_geometry()
    win.move(g.x + (g.width - win.get_size()[0]) // 2, g.y + 2)
    return False

def toggle(*_):
    global expanded
    expanded = not expanded
    update()

button.connect('clicked', toggle)
win.show_all(); update()
GLib.timeout_add_seconds(5, update)
Gtk.main()
ISLAND
chmod +x config/includes.chroot/usr/local/bin/simorgh-island
cat > config/includes.chroot/etc/xdg/autostart/simorgh-island.desktop <<'D'
[Desktop Entry]
Type=Application
Name=Simorgh Island
Exec=/usr/local/bin/simorgh-island
D

mkdir -p config/includes.chroot/usr/share/applications
for app in "WhatsApp|https://web.whatsapp.com" "Telegram|https://web.telegram.org" "ChatGPT|https://chatgpt.com" "Claude|https://claude.ai" "Gemini|https://gemini.google.com" "Grok|https://grok.com" "Copilot|https://copilot.microsoft.com"; do
  name=${app%%|*}; url=${app#*|}
  cat > config/includes.chroot/usr/share/applications/simorgh-${name,,}.desktop <<D
[Desktop Entry]
Type=Application
Name=$name
Exec=chromium --app=$url
Icon=internet-chat
Categories=Network;
D
done

mkdir -p config/includes.chroot/usr/local/bin config/includes.chroot/etc/xdg/autostart config/includes.chroot/etc/simorgh
cat > config/includes.chroot/etc/simorgh/picom.conf <<'P'
backend = "glx";
blur-method = "dual_kawase";
blur-strength = 5;
corner-radius = 14;
rounded-corners-exclude = [ "window_type = 'desktop'", "window_type = 'dock'" ];
opacity-rule = [ "88:class_g = 'Xfce4-terminal'", "90:class_g = 'Thunar'" ];
P
cat > config/includes.chroot/usr/local/bin/simorgh-glass <<'G'
#!/bin/sh
sleep 3
P=/panels/panel-1
xfconf-query -c xfce4-panel -p $P/background-style -n -t int -s 1
xfconf-query -c xfce4-panel -p $P/background-rgba -n -a -t double -t double -t double -t double -s 1 -s 1 -s 1 -s 0.25
xfconf-query -c xfwm4 -p /general/use_compositing -s false
picom --config /etc/simorgh/picom.conf || xfconf-query -c xfwm4 -p /general/use_compositing -s true
G
chmod +x config/includes.chroot/usr/local/bin/simorgh-glass
cat > config/includes.chroot/etc/xdg/autostart/simorgh-glass.desktop <<'D'
[Desktop Entry]
Type=Application
Name=Simorgh Liquid Glass
Exec=/usr/local/bin/simorgh-glass
D

S=config/includes.chroot/usr/share/sounds/simorgh
mkdir -p $S/stereo config/includes.chroot/usr/local/bin config/includes.chroot/etc/xdg/autostart
printf '[Sound Theme]\nName=Simorgh\nDirectories=stereo\n\n[stereo]\nOutputProfile=stereo\n' > $S/index.theme
cat > config/hooks/normal/9300-tones.hook.chroot <<'HOOK'
#!/bin/sh
set -e
python3 - /usr/share/sounds/simorgh/stereo <<'PY'
import math, struct, sys, wave
def make(path, notes, length):
    r = 44100
    buf = [0.0] * int(r * length)
    for start, f in notes:
        for n in range(int(start * r), len(buf)):
            t = n / r - start
            buf[n] += 0.25 * min(1, t / 0.01) * math.exp(-6 * t) * math.sin(2 * math.pi * f * t)
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(r)
        w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, x)) * 32767)) for x in buf))
d = sys.argv[1]
ring = [(b + i * 0.15, f) for b in (0, 1.2) for i, f in enumerate([659, 784, 988, 784, 1047])]
make(d + '/phone-incoming-call.wav', ring, 3.0)
make(d + '/message-new-instant.wav', [(0, 880), (0.12, 1319)], 0.8)
PY
HOOK
chmod +x config/hooks/normal/9300-tones.hook.chroot
cat > config/includes.chroot/usr/local/bin/simorgh-notify-sound <<'N'
#!/bin/sh
gsettings set org.gnome.desktop.sound theme-name simorgh 2>/dev/null
xfconf-query -c xsettings -p /Net/SoundThemeName -n -t string -s simorgh
dbus-monitor "interface='org.freedesktop.Notifications',member='Notify'" |
while read -r line; do
  case "$line" in *member=Notify*) paplay /usr/share/sounds/simorgh/stereo/message-new-instant.wav & ;; esac
done
N
chmod +x config/includes.chroot/usr/local/bin/simorgh-notify-sound
cat > config/includes.chroot/etc/xdg/autostart/simorgh-notify-sound.desktop <<'D'
[Desktop Entry]
Type=Application
Name=Simorgh Notification Sound
Exec=/usr/local/bin/simorgh-notify-sound
D

mkdir -p config/includes.chroot/usr/local/bin config/includes.chroot/etc/systemd/system config/includes.chroot/etc/xdg/autostart
cat > config/hooks/normal/9400-usb.hook.chroot <<'HOOK'
#!/bin/sh
set -e
python3 - /usr/share/sounds/simorgh/stereo <<'PY'
import math, struct, sys, wave
def make(path, notes):
    r = 44100
    buf = [0.0] * int(r * 0.9)
    for i, f in enumerate(notes):
        for n in range(int(i * 0.14 * r), len(buf)):
            t = n / r - i * 0.14
            buf[n] += 0.25 * min(1, t / 0.01) * math.exp(-9 * t) * math.sin(2 * math.pi * f * t)
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(r)
        w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, x)) * 32767)) for x in buf))
for name, notes in [('device-added', [523, 784]), ('device-removed', [784, 523]),
                    ('device-failed', [330, 330, 220]), ('dialog-error', [220, 185])]:
    make(sys.argv[1] + '/' + name + '.wav', notes)
PY
systemctl enable simorgh-usbfail.service
HOOK
chmod +x config/hooks/normal/9400-usb.hook.chroot
cat > config/includes.chroot/etc/systemd/system/simorgh-usbfail.service <<'U'
[Unit]
Description=Flag failed USB connections
[Service]
ExecStart=/bin/sh -c 'journalctl -kf -n0 | while read -r l; do case "$l" in *"unable to enumerate USB"*) date +%%s%%N > /run/simorgh-usb-fail ;; esac; done'
[Install]
WantedBy=multi-user.target
U
cat > config/includes.chroot/usr/local/bin/simorgh-usb-sound <<'N'
#!/bin/sh
D=/usr/share/sounds/simorgh/stereo
xfconf-query -c xsettings -p /Net/EnableEventSounds -n -t bool -s true
( last=$(cat /run/simorgh-usb-fail 2>/dev/null)
  while sleep 2; do
    now=$(cat /run/simorgh-usb-fail 2>/dev/null)
    [ "$now" != "$last" ] && paplay $D/device-failed.wav
    last=$now
  done ) &
udevadm monitor --udev --subsystem-match=usb/usb_device |
while read -r line; do
  case "$line" in
    *" add "*) paplay $D/device-added.wav & ;;
    *" remove "*) paplay $D/device-removed.wav & ;;
  esac
done
N
chmod +x config/includes.chroot/usr/local/bin/simorgh-usb-sound
cat > config/includes.chroot/etc/xdg/autostart/simorgh-usb-sound.desktop <<'D'
[Desktop Entry]
Type=Application
Name=Simorgh USB Sounds
Exec=/usr/local/bin/simorgh-usb-sound
D

mkdir -p config/includes.chroot/etc/systemd/system
cat > config/hooks/normal/9500-shutdown.hook.chroot <<'HOOK'
#!/bin/sh
set -e
python3 - /usr/share/sounds/simorgh-shutdown.wav <<'PY'
import math, struct, sys, wave
r = 44100
buf = [0.0] * int(r * 1.8)
for i, f in enumerate([783.99, 659.25, 523.25, 392.0]):
    for n in range(int(i * 0.2 * r), len(buf)):
        t = n / r - i * 0.2
        buf[n] += 0.22 * min(1, t / 0.02) * math.exp(-3 * t) * min(1, (len(buf) - n) / 2000) * math.sin(2 * math.pi * f * t)
with wave.open(sys.argv[1], 'wb') as w:
    w.setnchannels(1); w.setsampwidth(2); w.setframerate(r)
    w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, x)) * 32767)) for x in buf))
PY
systemctl enable simorgh-shutdown-sound.service
HOOK
chmod +x config/hooks/normal/9500-shutdown.hook.chroot
cat > config/includes.chroot/etc/systemd/system/simorgh-shutdown-sound.service <<'U'
[Unit]
Description=Simorgh shutdown sound
After=sound.target alsa-restore.service
Before=display-manager.service
[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/bin/true
ExecStop=-/usr/bin/aplay -q /usr/share/sounds/simorgh-shutdown.wav
TimeoutStopSec=6
[Install]
WantedBy=multi-user.target
U

mkdir -p config/includes.chroot/etc/systemd/system config/includes.chroot/etc/lightdm/lightdm.conf.d
cat > config/hooks/normal/9600-sign.hook.chroot <<'HOOK'
#!/bin/sh
set -e
python3 - /usr/share/sounds <<'PY'
import math, struct, sys, wave
def make(path, notes):
    r = 44100
    buf = [0.0] * int(r * 1.1)
    for i, f in enumerate(notes):
        for n in range(int(i * 0.16 * r), len(buf)):
            t = n / r - i * 0.16
            buf[n] += 0.25 * min(1, t / 0.015) * math.exp(-5 * t) * min(1, (len(buf) - n) / 2000) * math.sin(2 * math.pi * f * t)
    with wave.open(path, 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(r)
        w.writeframes(b''.join(struct.pack('<h', int(max(-1, min(1, x)) * 32767)) for x in buf))
make(sys.argv[1] + '/simorgh-signin.wav', [587.33, 880, 1174.66])
make(sys.argv[1] + '/simorgh-signout.wav', [1174.66, 880, 587.33])
PY
systemctl enable simorgh-boot-sound.service
HOOK
chmod +x config/hooks/normal/9600-sign.hook.chroot
cat > config/includes.chroot/etc/systemd/system/simorgh-boot-sound.service <<'U'
[Unit]
Description=Simorgh startup sound
After=sound.target alsa-restore.service
Before=display-manager.service
[Service]
Type=oneshot
ExecStart=-/usr/bin/aplay -q /usr/share/sounds/simorgh-startup.wav
TimeoutStartSec=8
[Install]
WantedBy=multi-user.target
U
printf '[Seat:*]\nsession-cleanup-script=/usr/bin/aplay -q /usr/share/sounds/simorgh-signout.wav\n' > config/includes.chroot/etc/lightdm/lightdm.conf.d/60-simorgh-sound.conf

cat > config/hooks/normal/9700-question.hook.chroot <<'HOOK'
#!/bin/sh
set -e
python3 - /usr/share/sounds/simorgh/stereo/dialog-question.wav <<'PY'
import math, struct, sys, wave
r = 44100
buf = [0.0] * int(r * 0.7)
for i, f in enumerate([659.25, 987.77]):
    for n in range(int(i * 0.18 * r), len(buf)):
        t = n / r - i * 0.18
        buf[n] += 0.28 * min(1, t / 0.01) * math.exp(-8 * t) * math.sin(2 * math.pi * f * t)
with wave.open(sys.argv[1], 'wb') as w:
    w.setnchannels(1); w.setsampwidth(2); w.setframerate(r)
    w.writeframes(b''.join(struct.pack('<h', int(x * 32767)) for x in buf))
PY
HOOK
chmod +x config/hooks/normal/9700-question.hook.chroot

mkdir -p config/includes.chroot/usr/local/bin config/includes.chroot/etc/xdg/autostart config/includes.chroot/usr/share/applications
cat > config/includes.chroot/usr/local/bin/simorgh-azan <<'AZAN'
#!/usr/bin/env python3
import datetime as dt, math, os, subprocess, sys, time
# Default: Tehran. Override in ~/.config/simorgh-azan with "latitude longitude"
LAT, LON = 35.6892, 51.3890
try:
    LAT, LON = map(float, open(os.path.expanduser('~/.config/simorgh-azan')).read().split())
except (OSError, ValueError):
    pass
rad, deg = math.radians, math.degrees

def times(day):
    n = day.toordinal() - dt.date(2000, 1, 1).toordinal()
    g = rad((357.529 + 0.98560028*n) % 360)
    q = (280.459 + 0.98564736*n) % 360
    L = rad(q + 1.915*math.sin(g) + 0.020*math.sin(2*g))
    e = rad(23.439 - 0.00000036*n)
    decl = math.asin(math.sin(e)*math.sin(L))
    ra = deg(math.atan2(math.cos(e)*math.sin(L), math.cos(L))) % 360
    eqt = ((q - ra + 180) % 360 - 180) / 15
    tz = dt.datetime.combine(day, dt.time(12)).astimezone().utcoffset().total_seconds() / 3600
    noon = 12 + tz - LON/15 - eqt
    def angle(a):
        c = (-math.sin(rad(a)) - math.sin(decl)*math.sin(rad(LAT))) / (math.cos(decl)*math.cos(rad(LAT)))
        return deg(math.acos(c)) / 15
    fmt = lambda h: '%02d:%02d' % divmod(round(h*60), 60)
    # University of Tehran method: Fajr 17.7, Maghrib 4.5
    return {'اذان صبح': fmt(noon - angle(17.7)), 'طلوع آفتاب': fmt(noon - angle(0.833)),
            'اذان ظهر': fmt(noon), 'اذان مغرب': fmt(noon + angle(4.5))}

def text():
    return '\n'.join(f'{k}: {v}' for k, v in times(dt.date.today()).items())

if '--print' in sys.argv:
    print(text())
elif '--show' in sys.argv:
    subprocess.run(['zenity', '--info', '--title=اوقات شرعی', '--text=' + text()])
else:
    last = None
    while True:
        now = dt.datetime.now()
        clock = now.strftime('%H:%M')
        for name, t in times(now.date()).items():
            if name.startswith('اذان') and t == clock and last != (now.date(), name):
                last = (now.date(), name)
                subprocess.run(['notify-send', '-u', 'critical', name, 'وقت اذانه'])
                sound = os.path.expanduser('~/azan.mp3')
                if os.path.exists(sound):
                    subprocess.Popen(['cvlc', '--play-and-exit', sound])
        time.sleep(20)
AZAN
chmod +x config/includes.chroot/usr/local/bin/simorgh-azan
printf '[Desktop Entry]\nType=Application\nName=Simorgh Azan\nExec=/usr/local/bin/simorgh-azan\n' > config/includes.chroot/etc/xdg/autostart/simorgh-azan.desktop
printf '[Desktop Entry]\nType=Application\nName=اوقات شرعی\nExec=/usr/local/bin/simorgh-azan --show\nIcon=appointment-soon\nCategories=Utility;\n' > config/includes.chroot/usr/share/applications/simorgh-azan.desktop

mkdir -p config/includes.chroot/usr/local/bin config/includes.chroot/etc/systemd/system config/includes.chroot/etc/xdg/autostart config/includes.chroot/usr/share/applications
cat > config/includes.chroot/usr/local/bin/simorgh-screen <<'PY'
#!/usr/bin/env python3
import sys, gi
gi.require_version('Gtk', '3.0')
from gi.repository import Gtk, Gdk

TEXTS = {
 'crash': ('#0067C0', ':(\n\nدفعه‌ی قبل سیمرغ درست خاموش نشد.\nبرای بستن، کلیک کن یا Esc بزن.'),
 'sos': ('#B00020', 'تماس اضطراری\n\nپلیس ۱۱۰    اورژانس ۱۱۵    آتش‌نشانی ۱۲۵\nاورژانس اجتماعی ۱۲۳    موبایل ۱۱۲\n\nاین کامپیوتر زنگ نمی‌زند. با تلفن تماس بگیر.'),
}
color, message = TEXTS[sys.argv[1]]
win = Gtk.Window()
label = Gtk.Label(label=message, justify=Gtk.Justification.CENTER)
box = Gtk.EventBox(); box.add(label); win.add(box)
css = Gtk.CssProvider()
css.load_from_data(f'window{{background:{color}}} label{{color:#fff;font-size:28px}}'.encode())
Gtk.StyleContext.add_provider_for_screen(Gdk.Screen.get_default(), css, 600)
box.connect('button-press-event', Gtk.main_quit)
win.connect('key-press-event', lambda w, e: e.keyval == Gdk.KEY_Escape and Gtk.main_quit())
win.connect('destroy', Gtk.main_quit)
win.fullscreen(); win.show_all(); Gtk.main()
PY
chmod +x config/includes.chroot/usr/local/bin/simorgh-screen
cat > config/includes.chroot/etc/systemd/system/simorgh-crashcheck.service <<'U'
[Unit]
Description=Flag unclean shutdown
After=systemd-journal-flush.service
[Service]
Type=oneshot
ExecStart=/bin/sh -c 'log=$(journalctl -b -1 -n 30 -q 2>/dev/null); [ -n "$log" ] && ! echo "$log" | grep -q "Journal stopped" && touch /run/simorgh-crashed || true'
[Install]
WantedBy=multi-user.target
U
printf '#!/bin/sh\nsystemctl enable simorgh-crashcheck.service\n' > config/hooks/normal/9800-crash.hook.chroot
chmod +x config/hooks/normal/9800-crash.hook.chroot
printf '[Desktop Entry]\nType=Application\nName=Simorgh Blue Screen\nExec=sh -c "[ -e /run/simorgh-crashed ] && simorgh-screen crash"\n' > config/includes.chroot/etc/xdg/autostart/simorgh-bluescreen.desktop
printf '[Desktop Entry]\nType=Application\nName=تماس اضطراری\nExec=simorgh-screen sos\nIcon=call-start\nCategories=Utility;\n' > config/includes.chroot/usr/share/applications/simorgh-sos.desktop

B=config/includes.chroot/usr/share/backgrounds
mkdir -p $B config/includes.chroot/usr/local/bin config/includes.chroot/usr/share/applications config/includes.chroot/etc/default/grub.d config/includes.chroot/etc/lightdm
cat > $B/simorgh-game.svg <<'SVG'
<svg xmlns="http://www.w3.org/2000/svg" width="1920" height="1080"><rect width="1920" height="1080" fill="#0B0221"/><circle cx="960" cy="620" r="260" fill="#FF2E88"/><rect y="640" width="1920" height="440" fill="#12043A"/><path stroke="#00F0FF" stroke-width="3" fill="none" d="M0 640H1920M0 700H1920M0 790H1920M0 920H1920M960 640L0 1080M960 640L480 1080M960 640V1080M960 640L1440 1080M960 640L1920 1080"/></svg>
SVG
cat > config/includes.chroot/usr/local/bin/simorgh-game <<'G'
#!/bin/sh
# Toggle gaming mode: neon wallpaper, no blur effects
F="$HOME/.cache/simorgh-game"
mkdir -p "$HOME/.cache"
if [ -e "$F" ]; then rm "$F"; W=/usr/share/backgrounds/simorgh.svg; M="حالت گیمینگ خاموش شد"; simorgh-glass &
else touch "$F"; W=/usr/share/backgrounds/simorgh-game.svg; M="حالت گیمینگ روشن شد"; pkill picom; xfconf-query -c xfwm4 -p /general/use_compositing -s false
fi
for p in $(xfconf-query -c xfce4-desktop -l | grep last-image); do xfconf-query -c xfce4-desktop -p "$p" -s "$W"; done
notify-send "Simorgh 2" "$M"
G
chmod +x config/includes.chroot/usr/local/bin/simorgh-game
printf '[Desktop Entry]\nType=Application\nName=حالت گیمینگ\nExec=simorgh-game\nIcon=applications-games\nCategories=Game;\n' > config/includes.chroot/usr/share/applications/simorgh-game.desktop
cat > config/includes.chroot/etc/default/grub.d/simorgh2.cfg <<'C'
GRUB_DISTRIBUTOR="Simorgh 2"
GRUB_BACKGROUND=/usr/share/backgrounds/simorgh-grub.png
GRUB_GFXMODE=auto
GRUB_TIMEOUT=8
C
printf '[greeter]\nbackground=/usr/share/backgrounds/simorgh.svg\ntheme-name=Adwaita-dark\nfont-name=Vazirmatn 12\nposition=50%%,center 62%%,center\nclock-format=%%H:%%M\nindicators=~clock;~spacer;~session;~language;~a11y;~power\nkeyboard=onboard\n' > config/includes.chroot/etc/lightdm/lightdm-gtk-greeter.conf
cat > config/hooks/normal/9900-simorgh2.hook.chroot <<'HOOK'
#!/bin/sh
set -e
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Simorgh 2"/' /usr/lib/os-release
rsvg-convert -w 1920 -h 1080 /usr/share/backgrounds/simorgh.svg -o /usr/share/backgrounds/simorgh-grub.png
# Optional extras: a failure here must not stop the build
apt-get install -y onboard || echo "onboard skipped"
echo "deb http://deb.debian.org/debian trixie-backports main contrib" > /etc/apt/sources.list.d/backports.list
apt-get update && apt-get install -y -t trixie-backports scrcpy adb || echo "scrcpy skipped"
HOOK
chmod +x config/hooks/normal/9900-simorgh2.hook.chroot

mkdir -p config/includes.chroot/etc/simorgh config/includes.chroot/etc/xdg/autostart config/includes.chroot/usr/share/icons/hicolor/scalable/apps
cat > config/includes.chroot/etc/simorgh/conky.conf <<'C'
conky.config = { alignment = 'top_left', gap_x = 30, gap_y = 60, own_window = true, own_window_type = 'desktop',
  own_window_argb_visual = true, own_window_argb_value = 90, double_buffer = true, use_xft = true,
  font = 'Vazirmatn:size=12', default_color = 'white', update_interval = 2, minimum_width = 240 }
conky.text = [[
${font Vazirmatn:bold:size=34}${time %H:%M}${font}
${time %A %d %B}
CPU ${cpu}%  ${cpubar 8}
RAM ${memperc}%  ${membar 8}
Disk ${fs_used_perc /}%  ${fs_bar 8 /}
]]
C
printf '[Desktop Entry]\nType=Application\nName=Simorgh Widgets\nExec=sh -c "sleep 4; conky -c /etc/simorgh/conky.conf"\n' > config/includes.chroot/etc/xdg/autostart/simorgh-widgets.desktop
icon() { printf '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><rect width="64" height="64" rx="15" fill="%s"/>%s</svg>' "$2" "$3" > config/includes.chroot/usr/share/icons/hicolor/scalable/apps/$1.svg; }
icon simorgh-game "#3A0CA3" '<rect x="10" y="22" width="44" height="22" rx="11" fill="#00F0FF"/><circle cx="43" cy="33" r="4" fill="#FF2E88"/><path d="M17 33h12M23 27v12" stroke="#3A0CA3" stroke-width="4"/>'
icon simorgh-azan "#1F6F78" '<circle cx="32" cy="32" r="18" fill="#FFE8B0"/><circle cx="40" cy="27" r="16" fill="#1F6F78"/>'
icon simorgh-sos "#B00020" '<path d="M27 12h10v15h15v10H37v15H27V37H12V27h15z" fill="#fff"/>'
cat > config/hooks/normal/9950-brand.hook.chroot <<'HOOK'
#!/bin/sh
set -e
for n in game azan sos; do
  f=/usr/share/applications/simorgh-$n.desktop
  [ -f $f ] && sed -i "s/^Icon=.*/Icon=simorgh-$n/" $f
done
# Own look for the installer; skipped if the Debian branding is missing
B=/etc/calamares/branding
if [ -d $B/debian ]; then
  cp -r $B/debian $B/simorgh
  sed -i -E 's/^(componentName:).*/\1 simorgh/; s/^( +(productName|shortProductName|versionedName|shortVersionedName|bootloaderEntryName):).*/\1 "Simorgh 2"/' $B/simorgh/branding.desc
  for k in productLogo productIcon; do
    f=$(sed -n -E "s/^ +$k: *\"?([^\" ]+).*/\1/p" $B/simorgh/branding.desc)
    case "$f" in *.png) rsvg-convert -w 256 -h 256 /usr/share/plymouth/themes/simorgh/logo.svg -o $B/simorgh/$f ;; esac
  done
  sed -i 's/^branding:.*/branding: simorgh/' /etc/calamares/settings.conf
fi
HOOK
chmod +x config/hooks/normal/9950-brand.hook.chroot

lb build
echo "ISO ready: $(pwd)/live-image-amd64.hybrid.iso"
