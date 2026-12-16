#!/data/data/com.termux/files/usr/bin/bash
# typ/e installer - local AI chat for Termux (by s/c, sycore.dev)
# Usage:  curl -fsSL https://type-sy.pages.dev/install.sh | bash
# Privacy: https://type.lab.sycore.dev/PRIVACY.md · Legal notice: https://sycore.dev/legal
set -euo pipefail

SITE="https://type-sy.pages.dev"
WEB="https://type.lab.sycore.dev"
LEGAL="https://sycore.dev/legal"

B=$'\e[1m'; C=$'\e[38;5;81m'; D=$'\e[2m'; R=$'\e[38;5;203m'; RS=$'\e[0m'
say()  { printf '%s\n' "$*"; }
fail() { printf '%s\n' "${R}$*${RS}"; exit 1; }

say ""
say "${B}${C}  typ/e${RS}  ${D}local AI for Termux · by s/c${RS}"
say "${D}  Privacy: $WEB/PRIVACY.md · Legal: $LEGAL${RS}"
say ""

[ -n "${PREFIX:-}" ] && [ -d "$PREFIX/bin" ] && command -v pkg >/dev/null 2>&1 \
  || fail "This installer only runs in Termux (Android)."
case "$(uname -m)" in
  aarch64|arm64) ;;
  *) say "${R}Note:${RS} $(uname -m) phones are not tested. A 64-bit ARM phone (aarch64) is recommended." ;;
esac
mem=$(awk '/^MemTotal:/ {printf "%d", $2/1024}' /proc/meminfo 2>/dev/null || echo 0)
if [ "$mem" -gt 0 ] && [ "$mem" -lt 5500 ]; then
  say "${R}Note:${RS} only ${mem} MB RAM. The small model needs about 3.8 GB, it may not run well."
fi

say "${B}1/3${RS} Installing Termux packages (llama-cpp, jq, curl) ..."
pkg install -y llama-cpp jq curl || fail "Package install failed. Try: pkg update, then run this again."

say "${B}2/3${RS} Downloading typ/e ..."
tmp="$PREFIX/bin/syc.new"
curl -fsSL --max-time 60 "$SITE/syc" -o "$tmp" || fail "Download failed: $SITE/syc"
head -c 200 "$tmp" | grep -q bash && bash -n "$tmp" || { rm -f "$tmp"; fail "The downloaded file is not valid. Nothing was installed."; }
chmod +x "$tmp"
mv -f "$tmp" "$PREFIX/bin/syc"

say "${B}3/3${RS} Done: $(syc --version)"
say ""
say "Start with:  ${B}${C}syc${RS}"
say "${D}On the first start the AI model is downloaded once from Hugging Face (2.8 to 4.6 GB, use Wi-Fi).${RS}"
say "${D}After that everything runs offline on your phone.${RS}"
say "${D}Update: syc --update   ·   Remove: syc --uninstall${RS}"
