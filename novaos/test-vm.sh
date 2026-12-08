#!/bin/sh
# Usage : ./test-vm.sh bios|uefi
ISO=$(ls ./*.iso | head -n1)
[ -f nova.qcow2 ] || qemu-img create -f qcow2 nova.qcow2 20G
if [ "$1" = "uefi" ]; then FW="-bios /usr/share/ovmf/OVMF.fd"; else FW=""; fi
exec qemu-system-x86_64 -enable-kvm -m 2048 -smp 2 -cpu host $FW \
  -cdrom "$ISO" -boot d -drive file=nova.qcow2,if=virtio,format=qcow2
