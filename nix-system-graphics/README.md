

---

```shell
nix --experimental-features "nix-command flakes" flake show github:michimussato/flake-prod/nix-system-graphics
nix --experimental-features "nix-command flakes" flake update --flake github:michimussato/flake-prod/nix-system-graphics
nix run 'github:numtide/system-manager' -- switch --flake '.'
```

```shell
# nix --experimental-features "nix-command flakes" shell 'nixpkgs#mesa-demos' --command glxgears
nix --experimental-features "nix-command flakes" shell 'nixpkgs#mesa-demos' --command eglinfo

# nix --experimental-features "nix-command flakes" run --extra-substituters https://cache.numtide.com

# nix --experimental-features "nix-command flakes" run 'github:numtide/system-manager' -- switch --flake '.'
# do you want to allow configuration setting 'extra-substituters' to be set to 'https://cache.numtide.com' (y/N)? y
# do you want to permanently mark this value as trusted (y/N)? y
# do you want to allow configuration setting 'extra-trusted-public-keys' to be set to 'niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=' (y/N)? y
# do you want to permanently mark this value as trusted (y/N)? y

nix --experimental-features "nix-command flakes" run 'github:numtide/system-manager' -- switch --flake github:michimussato/flake-prod?dir=nix-system-graphics
```