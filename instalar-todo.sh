#!/bin/bash
# The Ashen Arena - instalador del servidor, todo en un solo archivo (Ubuntu 22.04/24.04).
# Uso (como root, en la consola de Vultr):
#   curl -fsSL https://raw.githubusercontent.com/TU_USUARIO/ashen-server/main/instalar-todo.sh | bash -s -- tudominio.duckdns.org
set -e
DOM="$1"
if [ -z "$DOM" ]; then echo "Falta el dominio. Ejemplo: ... | bash -s -- ashenarena.duckdns.org"; exit 1; fi
if [ "$(id -u)" != "0" ]; then echo "Ejecutalo como root"; exit 1; fi
export DEBIAN_FRONTEND=noninteractive
APT="apt-get -o DPkg::Lock::Timeout=240 -y"
DIR=/opt/ashen-server
echo "== 1/6 Paquetes =="
$APT update
$APT install curl ca-certificates gnupg debian-keyring debian-archive-keyring apt-transport-https ufw
if ! command -v node >/dev/null || [ "$(node -v | cut -c2-3)" -lt 20 ]; then
  curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
  $APT install nodejs
fi
echo "== 2/6 Caddy (certificado https automatico) =="
if ! command -v caddy >/dev/null; then
  curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/gpg.key' | gpg --dearmor --yes -o /usr/share/keyrings/caddy-stable-archive-keyring.gpg
  curl -1sLf 'https://dl.cloudsmith.io/public/caddy/stable/debian.deb.txt' | tee /etc/apt/sources.list.d/caddy-stable.list
  $APT update
  $APT install caddy
fi
echo "== 3/6 Archivos del servidor =="
id ashen >/dev/null 2>&1 || useradd --system --home $DIR --shell /usr/sbin/nologin ashen
mkdir -p $DIR/data
base64 -d <<'PAYLOAD' | tar xz -C $DIR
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
/JQAUAAA
PAYLOAD
(cd $DIR && npm install --omit=dev --no-audit --no-fund)
chown -R ashen:ashen $DIR
echo "== 4/6 Servicio =="
cat > /etc/systemd/system/ashen.service <<UNIT
[Unit]
Description=The Ashen Arena (servidor multijugador)
After=network.target
[Service]
User=ashen
WorkingDirectory=$DIR
Environment=PORT=8080
Environment=HOST=127.0.0.1
Environment=DATA_DIR=$DIR/data
ExecStart=/usr/bin/node server.js
Restart=always
RestartSec=2
[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable ashen
systemctl restart ashen
echo "== 5/6 Caddy y firewall =="
cat > /etc/caddy/Caddyfile <<CADDY
$DOM {
	reverse_proxy 127.0.0.1:8080
}
CADDY
systemctl restart caddy
ufw allow OpenSSH >/dev/null
ufw allow 80/tcp >/dev/null
ufw allow 443/tcp >/dev/null
ufw --force enable >/dev/null
echo "== 6/6 Copia de seguridad diaria =="
mkdir -p /var/backups/ashen
cat > /etc/cron.daily/ashen-backup <<'CRON'
#!/bin/sh
tar czf /var/backups/ashen/data-$(date +%F).tgz -C /opt/ashen-server data
ls -1t /var/backups/ashen/data-*.tgz | tail -n +8 | xargs -r rm -f
CRON
chmod +x /etc/cron.daily/ashen-backup
sleep 3
echo
echo "LISTO. Proba abrir en el navegador:  https://$DOM/servers"
echo "Tiene que mostrar la lista de servidores en texto."
echo "Estado:  systemctl status ashen   |   Registro:  journalctl -u ashen -n 50"
