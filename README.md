# devops portfolio

A reproducible, resource-constrained DevOps lab. Two physical hosts, one declarative inventory, Docker for services, QEMU/cloud-init for VMs.

## Why this exists

This lab was originally made for a course with an outdated stack (Grafana 6.0, InfluxDB 1.7, TestLink). This repo is a rework: current versions, explicit decisions.

## Topology

| Host  | Role  | Runtime   | Services  |
| ---   | ---   | ---       | ---       |
| lab-main(i5, 16GB) | Heavy Lifting | Docker + QEMU/KVM | Jenkins, k3s, InfluxDB 3, Prometheus+Grafana, QaraTMS |
| lab-runner (i7, 24GB | Build & Aux | Docker + GH Actions runner | Nexus OSS, LocalStack, Self-hosted runner |

Cross-host networking: Tailscale. (flat private network, no exposed ports).
OS: lab-main runs Arch (Host only), lab-runner runs Fedora Server 44.
VMs on lab-main are Debian/Fedora cloud images, managed via cloud-init.
z
## Repository layout

    common/
        compose/        # reusable service definitions (databases, monitoring)
        cloud-init/     # cloud-init templates (.tpl), no secrets.
    hosts/
        lab-main/       # vms.yaml, create-vm, docker-compose.yml
        lab-runner/     # docker-compose.yml
    docs/
        lab-topology.md # hardware, memory budget, decisions
        decisions.md    # tool replacement and why

## Quick start

1. Common includes all the files to initialize a new system.
2.
