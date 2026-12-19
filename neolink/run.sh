#!/usr/bin/env bash
set -e

CONFIG_PATH=/data/options.json
TOML_CONFIG=$(jq --raw-output '.config_file' "$CONFIG_PATH")

echo "[INFO] Pornire Neolink cu fisierul de configurare: ${TOML_CONFIG}"

if [ ! -f "$TOML_CONFIG" ]; then
    echo "[WARNING] Fisierul ${TOML_CONFIG} nu exista!"
    echo "[INFO] Se creeaza un exemplu de configurare la ${TOML_CONFIG}..."
    cat <<EOF > "$TOML_CONFIG"
# Exemplu configurare Neolink
bind = "0.0.0.0"
bind_port = 8554

[[cameras]]
name = "camera_exemplu"
username = "admin"
password = "parola_ta"
address = "192.168.1.100:9000"
EOF
    echo "[INFO] Editeaza ${TOML_CONFIG} cu datele camerelor tale si reporneste add-on-ul."
fi

exec /usr/local/bin/neolink rtsp --config "$TOML_CONFIG"
