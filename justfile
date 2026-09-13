sync-nixos:
    sudo cp ./nixos/flake.nix /etc/nixos/flake.nix
    sudo cp ./nixos/flake.lock /etc/nixos/flake.lock
    sudo cp ./nixos/hosts/* /etc/nixos/hosts/
    sudo mkdir -p /etc/nixos/secrets
    sudo cp ./nixos/secrets/secrets.yaml /etc/nixos/secrets/secrets.yaml
