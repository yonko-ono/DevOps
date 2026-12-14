#cloud-config
hostname: ${VM_HOSTNAME}
users:
	-	name:	${VM_USER}
		sudo:	ALL=(ALL) NOPASSWD:ALL
		ssh_authorized_keys:
			- ${SSH_KEY}
package_update: true
packages:
	- qemu-guest-agent
	- wget curl git
runcmd:
	- systemctl enable --now qemu-guest-agent
