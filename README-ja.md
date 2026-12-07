# container-images

[English](README.md) | 日本語

[Apple container](https://github.com/apple/container) の `container machine` 向けに作った、すぐ使える Linux イメージ集。

```bash
container machine create --name dev ghcr.io/taku-o/ubuntu-24.04:latest
container machine run -n dev
```

## 特徴

- `container machine` 用のイメージ。マシンを作ればそのままログインして使える

## 提供イメージ

| イメージ | ベース | Containerfile |
|---|---|---|
| [`ghcr.io/taku-o/ubuntu-24.04:latest`](https://github.com/users/taku-o/packages/container/package/ubuntu-24.04) | `ubuntu:24.04` | `ubuntu-24_04` |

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

## 動作環境

- Apple silicon 搭載の Mac
- macOS 26 以降
- [Apple container](https://github.com/apple/container)
