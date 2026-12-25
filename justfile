sync-nixos:
    sudo cp ./nixos/flake.nix /etc/nixos/flake.nix
    sudo cp ./nixos/flake.lock /etc/nixos/flake.lock
    sudo cp ./nixos/hosts/* /etc/nixos/hosts/
    sudo mkdir -p /etc/nixos/secrets
    sudo cp ./nixos/secrets/secrets.yaml /etc/nixos/secrets/secrets.yaml

verify-homelab:
    dig doubleclick.net @192.168.1.1 +short | head -n 3
    dig +short git.nealwang.dev | head -n 3
    curl -fsSI https://git.nealwang.dev | head -n 1
    curl -fsSI https://photos.nealwang.dev | head -n 1
    curl -fsSI https://folio.nealwang.dev | head -n 1
    ssh minas-tirith hostname
    ssh -t minas-tirith 'sudo sshd -T | grep -i macs'
    ssh minas-tirith 'systemctl is-active cloudflared-tunnel-876e057d-dd25-4e7a-89c8-f242719b4a6a.service miniflux.service forgejo-runner.service immich-server.service immich-machine-learning.service docker-immich-folio.service postgresql.service redis-immich.service forgesync-job-github.timer'
    ssh minas-tirith 'curl -fsS http://127.0.0.1:7211/api/health >/dev/null'
