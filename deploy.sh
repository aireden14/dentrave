#!/bin/sh
# Выкладка dentrave.com на сервер bots-1 (Hetzner, 78.18.13.247).
# Сайт раздаёт Caddy из /opt/bots/dentrave-site (блок dentrave.com в /opt/bots/caddy/Caddyfile).
# VPN-сайт - отдельный поддомен vpn.dentrave.com (сервер 109.120.176.253), к этому сайту не относится.
# Выкладываются только закоммиченные файлы; служебные файлы и папка vpn/ не попадают.
set -e
cd "$(dirname "$0")"
git ls-files \
  | grep -vE '^(check\.py|deploy\.sh|PLAN\.md|README\.md|ОПИСАНИЕ_КАНАЛА\.md|\.gitignore|\.nojekyll|CNAME)$|^(tools|vpn)/' \
  | COPYFILE_DISABLE=1 tar --no-xattrs -cf - -T - \
  | ssh bots 'set -e; rm -rf /opt/bots/dentrave-site.new; mkdir /opt/bots/dentrave-site.new; tar xf - -C /opt/bots/dentrave-site.new; rm -rf /opt/bots/dentrave-site.old; cp -a /opt/bots/dentrave-site /opt/bots/dentrave-site.old; rsync -a --delete /opt/bots/dentrave-site.new/ /opt/bots/dentrave-site/; rm -rf /opt/bots/dentrave-site.new; find /opt/bots/dentrave-site -type f | wc -l'
echo "Готово: https://dentrave.com"
