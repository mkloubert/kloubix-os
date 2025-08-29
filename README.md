# KloubiX OS

## Preparations

### MacOS

```bash
brew install nasm xorriso make rustup-init
rustup-init -y   # installiert Rust (stable) inkl. cargo

# neues Shell-Fenster öffnen oder:
source $HOME/.cargo/env
```

#### Build

```bash
make
```

#### Run

- install and open [UTM](https://mac.getutm.app)
- create new VM
- use legacy hardware, not UEFI
- select [kloubix.iso](./dist/kloubix.iso)
- 128-256 MB RAM, 8 GB disc
- start

## License

[GNU Public License v3](https://www.gnu.org/licenses/gpl-3.0.en.html)
