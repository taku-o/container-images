# container-images

English | [日本語](README-ja.md)

Ready-to-use Linux images for `container machine` in [Apple container](https://github.com/apple/container).

```bash
container machine create --name dev ghcr.io/taku-o/ubuntu-24.04:latest
container machine run -n dev
```

## Features

- Built for `container machine`. Create a machine and log in right away
- systemd included. Manage services with `systemctl`
- Ships with OpenSSH server, network tools, `sudo`, and `vim`
- `unminimize`d, so `man` pages and the rest work just like a regular Ubuntu install
- Published on GitHub Container Registry (`ghcr.io`). Just `pull` and go

## Quick Start

Install Apple container with Homebrew.

```bash
brew install container
container system start
container image pull ghcr.io/taku-o/ubuntu-24.04:latest
container machine create --name dev ghcr.io/taku-o/ubuntu-24.04:latest
container machine run -n dev
```

`container machine run` boots the machine if it is stopped, then opens a login shell.

## Images

| Image | Base | Containerfile |
|---|---|---|
| `ghcr.io/taku-o/ubuntu-24.04:latest` | `ubuntu:24.04` | `ubuntu-24_04` |

## Ubuntu 24.04 Image Contents

### Packages

| Purpose | Packages |
|---|---|
| init | `systemd`, `dbus` |
| Remote login | `openssh-server` |
| Networking | `net-tools`, `iproute2`, `iputils-ping`, `curl`, `wget` |
| Editor / docs | `vim-tiny`, `man` |
| Privileges | `sudo` |

### Configuration

| Item | Setting |
|---|---|
| systemd default target | `multi-user.target` |
| Masked units | `dev-hugepages.mount`, `sys-fs-fuse-connections.mount`, `systemd-update-utmp.service`, `systemd-tmpfiles-setup.service`, `console-getty.service` |
| Disabled units | `networkd-dispatcher.service` |
| machine-id | `/etc/machine-id` and `/var/lib/dbus/machine-id` are empty, so each machine gets its own ID |
| sshd | `AcceptEnv LANG LC_*` is commented out, so the host's locale settings are not carried over |

## Managing Machines

```bash
# Run a command
container machine run -n dev uname -a

# Log in as root
container machine run -n dev --root

# Change CPUs and memory (applied after restart)
container machine set -n dev cpus=4 memory=8G

# Stop and delete
container machine stop dev
container machine delete dev
```

## Building and Publishing

```bash
make
```

`make` (or `make ubuntu-24_04`) runs the following steps in order:

1. Build the image from `ubuntu-24_04` (`taku-o/ubuntu-24.04:latest`)
2. Tag it as `ghcr.io/taku-o/ubuntu-24.04:latest`
3. Log in to `ghcr.io`
4. Push it to `ghcr.io`

## Requirements

- Mac with Apple silicon
- macOS 26 or later
- [Apple container](https://github.com/apple/container)
