## Smart Bash

```bash
sudo pacman -S --needed bash-completion starship
paru -S --needed blesh-git
```

## .bashrc

Near the top:

```bash
[[ $- == *i* ]] && source /usr/share/blesh/ble.sh --noattach
```

At the bottom:

```bash
eval "$(starship init bash)"
[[ ${BLE_VERSION-} ]] && ble-attach
```

Reload with `exec bash`

