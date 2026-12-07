# container-images

English | [日本語](README-ja.md)

Ready-to-use Linux images for `container machine` in [Apple container](https://github.com/apple/container).

```bash
container machine create --name dev ghcr.io/taku-o/ubuntu-24.04:latest
container machine run -n dev
```

## Features

- Built for `container machine`. Create a machine and log in right away

## Images

| Image | Base | Containerfile |
|---|---|---|
| [`ghcr.io/taku-o/ubuntu-24.04:latest`](https://github.com/users/taku-o/packages/container/package/ubuntu-24.04) | `ubuntu:24.04` | `ubuntu-24_04` |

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

## Requirements

- Mac with Apple silicon
- macOS 26 or later
- [Apple container](https://github.com/apple/container)
