# PostgreSQL HA Cluster (Patroni)

This repository contains a Dockerfile to build a PostgreSQL 16 HA cluster using:
- Patroni
- etcd
- HAProxy

## Build Image
docker build -t pg-ha-cluster .

## Run Container
docker run -d pg-ha-cluster
