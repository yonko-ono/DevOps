# Hardware Information
lab-main:
    - OS: Arch Linux
    - CPU: Intel Core i5-8250U (8)
    - GPU: HD620
    - RAM: 16GB
    - Swap: 16GB
    - Disk:
        - / 64GB/ext4
        - /home 840GB/ext4
lab-runner:
    - OS: Fedora Linux 44 (Server)
    - CPU: Intel Core i7-7700HQ (8)
    - GPU: HD630/GTX1050M
    - RAM: 24GB
    - Swap: 8GB
    - Disk:
        - /                 <- 240GB/xfs
        - /data             <- 400GB/xfs
        - /var/lib/docker   <- 540GB/xfs
    - Network:
        - Tailscale
        - Virtual Bridge?

# Network lab topology
Starlink:
  - main Network, home Network. 200Mb plan.
Mikrotik:
  - Port1: Starlink Ethernet -> Mikrotik Port 1. Provides Internet access.
  - Port2: Mikrotik -> Cudy AP, 100Mb Network Cap. (To be updated)
  - Port3: Off.
  - Port4: Off.
  - Port5: Admin interface. Whitelist-only.
Cudy AP:
  - WAN Port: Mikrotik Ethernet from Port 1.
  - LAN Port 1: Cudy AP -> lab-runner.
  - LAN Port 2: Nintendo Switch. Mikrotik rules drop Network access for this static IP.

# Application
lab-main will do the heavy lifting, memory is not a concern.
lab-runner will take care of hosting some low-memory impact apps,
