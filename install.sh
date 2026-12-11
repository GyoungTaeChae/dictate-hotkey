#!/usr/bin/env bash
# Install the Super+G dictation hotkey (GNOME on X11, NVIDIA GPU).
set -euo pipefail
cd "$(dirname "$0")"

sudo apt-get install -y python3-venv python3-gi gir1.2-gtk-3.0 xdotool xclip pulseaudio-utils

VENV=~/.local/share/dictate/venv
python3 -m venv --system-site-packages "$VENV"
"$VENV/bin/pip" install -q faster-whisper nvidia-cublas-cu12 "nvidia-cudnn-cu12==9.*"

mkdir -p ~/.local/bin
sed "1s|.*|#!$VENV/bin/python|" dictate > ~/.local/bin/dictate
chmod +x ~/.local/bin/dictate

KEY=org.gnome.settings-daemon.plugins.media-keys
P=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/dictate/
LIST=$(gsettings get $KEY custom-keybindings)
if [[ $LIST != *"$P"* ]]; then
  if [[ $LIST == "@as []" || $LIST == "[]" ]]; then LIST="['$P']"; else LIST="${LIST%]}, '$P']"; fi
  gsettings set $KEY custom-keybindings "$LIST"
fi
gsettings set $KEY.custom-keybinding:$P name 'Dictate'
gsettings set $KEY.custom-keybinding:$P command "$HOME/.local/bin/dictate"
gsettings set $KEY.custom-keybinding:$P binding '<Super>g'
echo "Done. Press Super+G and speak. The first run downloads the Whisper model (about 1.6 GB)."
