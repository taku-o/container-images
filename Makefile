.PHONY: default ubuntu-24_04

default: ubuntu-24_04

ubuntu-24_04:
	container build -f ubuntu-24_04 -t taku-o/ubuntu-24.04:latest .
	container image tag taku-o/ubuntu-24.04:latest ghcr.io/taku-o/ubuntu-24.04:latest
	container registry login ghcr.io -u taku-o
	container image push ghcr.io/taku-o/ubuntu-24.04:latest

