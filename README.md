# Dotfiles

This repository contains dotfiles managed by [chezmoi](https://www.chezmoi.io/).

## Install a package using nix

Add package to [flake.nix](./flake.nix)

```sh
git add ./flake.nix
```

```sh
nix -v profile upgrade chezmoi
```
