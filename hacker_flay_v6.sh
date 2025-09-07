#!/usr/bin/env bash
# HACKER_FLAY v6 — Toolkit (clean, colored, menu-driven)
# Use only for legal/authorized testing & education.
# Structure: 1) OSINT (6 fitur) 2) Deface Maker (JSO) 3) Dark Web 4) Menu Lain (10 fitur) 5) About 0) Exit

set -euo pipefail
IFS=$'\n\t'

# Colors
R='\033[1;31m'; G='\033[1;32m'; Y='\033[1;33m'; B='\033[1;34m'; C='\033[1;36m'; M='\033[1;35m'; N='\033[0m'

# ---------- ASCII banners ----------
cyber_skull(){
cat <<'EOF'
      ______
   .-'      `-.
  /            \
 |,  .-.  .-.  ,|
 | )(_o/  \o_)( |
 |/     /\     \|
 (_     ^^     _)
  \__|IIIIII|__/
   | \IIIIII/ |
   \          /
    `--------`
      HACKER FLAY v6
EOF
}

icon_osint(){
cat <<'EOF'
   ____
  / ___|  ___ _ ____   _____ _ __
 | |  _ / _ \ '__\ \ / / _ \ '__|
 | |_| |  __/ |   \ V /  __/ |
  \____|\___|_|    \_/ \___|_|
EOF
}

icon_jso(){
cat <<'EOF'
   _____
  |_   _|__  _ __ ___
    | |/ _ \| '__/ _ \
    | | (_) | | |  __/
    |_|\___/|_|  \___|
EOF
}

icon_dark(){
cat <<'EOF'
   _____             _
  |  __ \           | |
  | |  | | __ _  ___| | __
  | |  | |/ _` |/ __| |/ /
  | |__| | (_| | (__|   <
  |_____/ \__,_|\___|_|\_\
EOF
}

icon_more(){
cat <<'EOF'
  __  __
 |  \/  | ___  _ __ ___
 | |\/| |/ _ \| '__/ _ \
 | |  | | (_) | | |  __/
 |_|  |_|\___/|_|  \___|
EOF
}

# ---------- Helpers ----------
need(){ command -v "$1" >/dev/null 2>&1; }
maybe_install(){ if ! need "$1"; then
  if need pkg; then pkg install -y "$1" >/dev/null 2>&1 || true; fi; fi; }
pause(){ read -rp "Tekan Enter untuk lanjut..." _; }

# ---------- Scrolling colored text once ----------
scroll_once(){
  msg=">>> TOOLS INI DIBUAT OLEH CYBER FLAY <<<"
  for ((i=0;i<${#msg};i++)); do
    ch="${msg:$i:1}"
    case $((i%4)) in 0) col="$C";; 1) col="$G";; 2) col="$Y";; 3) col="$M";; esac
    printf "%s" "${col}${ch}${N}"
    sleep 0.01
  done
  printf "\n\n"
}

# ---------- OSINT (6 fitur) ----------
osint_menu(){
  while true; do
    clear
    printf "%b" "${B}======= OSINT (1-6) =======${N}\n"
    printf "%b" "1) IP Geolocation\n2) DNS Lookup\n3) Subdomain Finder (crt.sh)\n4) HTTP Header Grabber\n5) Website Tech Detect (WhatCMS demo)\n6) Cek Username (50 situs)\n0) Kembali\n${N}"
    read -rp "Pilih (0-6): " O
    case "$O" in
      1)
        read -rp "IP: " ip
        curl -s "https://ipapi.co/$ip/json/" || echo "Gagal"
        pause
        ;;
      2)
        read -rp "Domain: " d
        curl -s "https://api.hackertarget.com/dnslookup/?q=$d" || echo "Gagal"
        pause
        ;;
      3)
        read -rp "Domain: " d
        echo "Mencari subdomain (crt.sh output)..."
        curl -s "https://crt.sh/?q=%25.$d&output=json" | sed 's/},{/\n/g' || echo "Gagal"
        pause
        ;;
      4)
        read -rp "Domain/URL (contoh: https://example.com): " d
        curl -Is "$d" 2>/dev/null || echo "Gagal ambil header"
        pause
        ;;
      5)
        read -rp "URL/Domain: " d
        echo "WhatCMS (demo):"
        curl -s "https://api.whatcms.org/?key=DEMO&url=$d" || echo "Gagal"
        pause
        ;;
      6)
        read -rp "Username: " user
        echo "Memeriksa 50 situs untuk: $user"
        UA="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/115 Safari/537.36"
        sites=(
"facebook.com" "instagram.com" "twitter.com" "tiktok.com/@" "github.com" "gitlab.com" "reddit.com/user" "pinterest.com" "medium.com/@" "stackoverflow.com/users"
"quora.com/profile" "tumblr.com" "flickr.com/people" "vimeo.com" "soundcloud.com" "open.spotify.com/user" "steamcommunity.com/id" "discord.com/users" "t.me" "linkedin.com/in"
"snapchat.com/add" "ok.ru/profile" "vk.com" "twitch.tv" "dailymotion.com" "about.me" "producthunt.com/@" "hackerone.com" "kaggle.com" "goodreads.com" "last.fm/user"
"wattpad.com/user" "archive.org/details" "trello.com" "notion.so" "canva.com" "dribbble.com" "behance.net" "deviantart.com" "flipboard.com" "slideshare.net" "tripadvisor.com/Profile"
"booking.com" "myanimelist.net/profile" "crunchyroll.com" "roblox.com/users" "patreon.com"
        )
        for s in "${sites[@]}"; do
          if [[ "$s" == *"/@"* || "$s" == *"/user" || "$s" == *"/users" || "$s" == *"/id" || "$s" == *"/in" || "$s" == *"/profile" || "$s" == *"/people" || "$s" == *"/add" || "$s" == *"/Profile" ]]; then
            url="https://${s}${user}"
          else
            url="https://${s}/${user}"
          fi
          code=$(curl -A "$UA" -m 8 -s -L -o /dev/null -w "%{http_code}" "$url" || echo "000")
          if [[ "$code" =~ ^(200|301|302)$ ]]; then
            echo -e "${G}[+] DITEMUKAN: ${url}${N}"
          else
            echo -e "${R}[-] TIDAK: ${url}${N}"
          fi
        done
        pause
        ;;
      0) break ;;
      *)
        echo "Pilihan tidak valid"; pause ;;
    esac
  done
}

# ---------- Deface maker (JSO) ----------
jso_menu(){
  clear
  printf "%b" "${Y}"; icon_jso; printf "%b" "${N}"
  echo -e "${Y}=== PEMBUATAN JSO (Deface helper) ===${N}"
  read -rp "Tekan ENTER untuk buka haxor.my.id (buat HTML)... " _
  if command -v termux-open-url >/dev/null 2>&1; then
    termux-open-url "https://haxor.my.id"
  else
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "https://haxor.my.id"
    else
      echo "Buka manual: https://haxor.my.id"
    fi
  fi
  read -rp "Setelah selesai di browser, ketik 'lanjutkan' untuk paste HTML (atau Enter batal): " L
  if [[ "$L" != "lanjutkan" ]]; then echo "Dibatalkan"; return; fi
  echo "Tempel HTML kamu di bawah (akhiri CTRL+D):"
  tmp="$(mktemp)"; cat > "$tmp"
  read -rp "Nama output (tanpa ekstensi) [hasil]: " out
  if [[ -z "$out" ]]; then out="hasil"; fi
  mv "$tmp" "${out}.jso"
  echo "[+] File dibuat: $(pwd)/${out}.jso"
  pause
}

# ---------- Menu Lain (10 fitur) ----------
menu_lain(){
  while true; do
    clear
    printf "%b" "${B}===== MENU LAIN (10 fitur) =====${N}\n"
    printf "%b" "1) Cek Cuaca (wttr.in)\n2) Kalkulator (bc)\n3) Nama Hacker Random\n4) Chat AI (web)\n5) Base64 Encode/Decode\n6) Hash (MD5/SHA256)\n7) Password Generator\n8) IP Public\n9) Speedtest (jika terpasang)\n10) Kalender\n0) Kembali\n${N}"
    read -rp "Pilih: " U
    case "$U" in
      1) read -rp "Kota: " k; curl -s "wttr.in/${k}?format=3"; pause ;;
      2) echo "Ketik 'quit' untuk keluar"; while read -rp "expr> " e; do [[ "$e" == "quit" ]] && break; echo "$e" | bc; done; pause ;;
      3) arr=("DarkGhost" "CyberNinja" "ShadowX" "NullByte" "RootKing"); echo "Nama: ${arr[$RANDOM % ${#arr[@]}]}"; pause ;;
      4) if command -v termux-open-url >/dev/null 2>&1; then termux-open-url "https://chat.openai.com"; else echo "Buka: https://chat.openai.com"; fi; pause ;;
      5) read -rp "Teks: " t; echo "Encode: $(echo -n "$t" | base64)"; echo "Decode: $(echo -n "$t" | base64 -d 2>/dev/null)"; pause ;;
      6) read -rp "Teks: " t; echo "MD5: $(echo -n "$t"|md5sum|awk '{print $1}')"; echo "SHA256: $(echo -n "$t"|sha256sum|awk '{print $1}')"; pause ;;
      7) openssl rand -base64 12; pause ;;
      8) curl -s ifconfig.me || echo "Gagal ambil IP publik"; pause ;;
      9) if command -v speedtest-cli >/dev/null 2>&1; then speedtest-cli; elif command -v speedtest >/dev/null 2>&1; then speedtest; else echo "Install speedtest via pkg install speedtest"; fi; pause ;;
      10) cal; pause ;;
      0) break ;;
      *) echo "Pilihan tidak valid"; pause ;;
    esac
  done
}

# ---------- Dark Web (menu 3) ----------
darkweb_menu(){
  clear
  printf "%b" "${R}"; icon_dark; printf "%b" "${N}"
  echo -e "${R}== DARK WEB ACCESS (EDUKASI) ==${N}"
  echo "- Saat memilih, browser akan dibuka ke Hidden Wiki (mirror)."
  echo "- Untuk akses .onion yang sebenarnya gunakan Tor Browser / Orbot."
  read -rp "Tekan Enter untuk buka di browser..." _
  if command -v termux-open-url >/dev/null 2>&1; then
    termux-open-url "https://thehiddenwiki.org/"
  else
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "https://thehiddenwiki.org/"
    else
      echo "Buka manual: https://thehiddenwiki.org/"
    fi
  fi
  pause
}

# ---------- About (menu 4) ----------
about_menu(){
  clear
  cyber_skull
  echo
  printf "%b" "${Y}>>> TOOLS INI DIBUAT OLEH CYBER FLAY <<<${N}\n\n"
  echo "Versi: v6"
  echo "Author: FLAY"
  echo "Gunakan hanya untuk tujuan legal/edukasi/bug bounty."
  pause
}

# ---------- Main menu (4 utama) ----------
main_loop(){
  while true; do
    clear
    cyber_skull
    echo -e "${Y}"
    scroll_once
    echo -e "${N}"
    printf "%b" "${G}┌────────────────────────────────────────────┐${N}\n"
    printf "%b" "${G}│  ${Y}[1] OSINT TOOLS                         ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[2] DEFACE MAKER (JSO)                 ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[3] DARK WEB ACCESS                    ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[4] MENU LAIN                          ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[5] ABOUT                              ${G}│${N}\n"
    printf "%b" "${G}│  ${Y}[0] KELUAR                              ${G}│${N}\n"
    printf "%b" "${G}└────────────────────────────────────────────┘${N}\n"
    read -rp "Pilih menu: " M
    case "$M" in
      1) printf "%b" "${B}"; icon_osint; printf "%b" "${N}"; osint_menu ;;
      2) printf "%b" "${C}"; icon_jso; printf "%b" "${N}"; jso_menu ;;
      3) printf "%b" "${R}"; icon_dark; printf "%b" "${N}"; darkweb_menu ;;
      4) printf "%b" "${Y}"; icon_more; printf "%b" "${N}"; menu_lain ;;
      5) about_menu ;;
      0) echo "Terima kasih telah menggunakan HACKER FLAY!"; exit 0 ;;
      *) echo "Pilihan tidak valid"; pause ;;
    esac
  done
}

main_loop
