#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

for host in hetzner nixpi nixzero; do
  printf 'Evaluating %s...\n' "$host"
  nix eval --raw --no-write-lock-file \
    ".#nixosConfigurations.$host.config.system.build.toplevel.drvPath"
  printf '\n'
done

printf 'Checking WoW API proxy address configuration...\n'
wow_proxy_trusted=$(nix eval --json --no-write-lock-file \
  .#nixosConfigurations.hetzner.config --apply 'config:
    let location = config.services.nginx.virtualHosts."wow-api.infiniter.tech".locations."/";
    in config.systemd.services.wow-api.environment.WOW_TRUST_LOOPBACK_PROXY == "1"
       && builtins.match ".*proxy_set_header X-Real-IP [$]remote_addr;.*" location.extraConfig != null')
if [[ "$wow_proxy_trusted" != true ]]; then
  echo 'The WoW API requires Nginx to overwrite X-Real-IP.' >&2
  exit 1
fi

printf 'Evaluating nixzero SD image...\n'
nix eval --raw --no-write-lock-file \
  .#nixosConfigurations.nixzero.config.system.build.sdImage.drvPath
printf '\nAll host derivations evaluated; no systems built or activated.\n'
