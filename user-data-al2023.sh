#!/bin/bash
set -euo pipefail

dnf install -y httpd
install -d -m 0755 /var/www/html

cat >/var/www/html/index.html <<'HTML'
<!doctype html>
<html lang="pt-BR">
<meta charset="utf-8">
<title>Laboratório EC2</title>
<h1>Servidor web de laboratório</h1>
<p>Página demonstrativa publicada na inicialização da instância.</p>
</html>
HTML

printf 'ok\n' >/var/www/html/healthz
chmod 0644 /var/www/html/index.html /var/www/html/healthz
systemctl enable --now httpd
