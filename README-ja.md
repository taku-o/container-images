# container-images

[English](README.md) | 日本語

[Apple container](https://github.com/apple/container) の `container machine` 向けに作った、すぐ使える Linux イメージ集。

```bash
container machine create --name dev ghcr.io/taku-o/ubuntu-24.04:latest
container machine run -n dev
```

## 特徴

- `container machine` 用のイメージ。マシンを作ればそのままログインして使える
- systemd を組み込み済み。`systemctl` でサービスを管理できる
- OpenSSH サーバー、ネットワークツール、`sudo`、`vim` を同梱
- `unminimize` 済みなので、`man` ページなど通常の Ubuntu と同じ環境で使える
- GitHub Container Registry（`ghcr.io`）で公開。`pull` するだけで使える

## クイックスタート

Apple container は Homebrew でインストールできる。

```bash
brew install container
container system start
container image pull ghcr.io/taku-o/ubuntu-24.04:latest
container machine create --name dev ghcr.io/taku-o/ubuntu-24.04:latest
container machine run -n dev
```

`container machine run` は、マシンが止まっていれば起動してからログインシェルを開く。

## 提供イメージ

| イメージ | ベース | Containerfile |
|---|---|---|
| `ghcr.io/taku-o/ubuntu-24.04:latest` | `ubuntu:24.04` | `ubuntu-24_04` |

## Ubuntu 24.04 イメージの内容

### 同梱パッケージ

| 用途 | パッケージ |
|---|---|
| init | `systemd`, `dbus` |
| リモートログイン | `openssh-server` |
| ネットワーク | `net-tools`, `iproute2`, `iputils-ping`, `curl`, `wget` |
| エディタ・ドキュメント | `vim-tiny`, `man` |
| 権限 | `sudo` |

### 設定

| 項目 | 内容 |
|---|---|
| systemd の既定ターゲット | `multi-user.target` |
| マスク済みのユニット | `dev-hugepages.mount`, `sys-fs-fuse-connections.mount`, `systemd-update-utmp.service`, `systemd-tmpfiles-setup.service`, `console-getty.service` |
| 無効化済みのユニット | `networkd-dispatcher.service` |
| machine-id | `/etc/machine-id` と `/var/lib/dbus/machine-id` を空にしてある。マシンごとに別の ID が振られる |
| sshd | `AcceptEnv LANG LC_*` をコメントアウト済み。ホスト側のロケール設定を持ち込まない |

## マシンの操作

```bash
# コマンドを実行する
container machine run -n dev uname -a

# root でログインする
container machine run -n dev --root

# CPU・メモリを変更する（再起動後に反映）
container machine set -n dev cpus=4 memory=8G

# 停止・削除する
container machine stop dev
container machine delete dev
```

## イメージのビルドと公開

```bash
make
```

`make`（または `make ubuntu-24_04`）は次の処理を順に実行する。

1. `ubuntu-24_04` からイメージをビルドする（`taku-o/ubuntu-24.04:latest`）
2. `ghcr.io/taku-o/ubuntu-24.04:latest` のタグを付ける
3. `ghcr.io` にログインする
4. `ghcr.io` に push する

## 動作環境

- Apple silicon 搭載の Mac
- macOS 26 以降
- [Apple container](https://github.com/apple/container)
