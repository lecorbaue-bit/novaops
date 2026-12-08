NovaOS - projet live-build (Debian 13 trixie, XFCE, Calamares)

1) Sur Debian/Ubuntu :  sudo apt install live-build qemu-system-x86 ovmf
2) Construire l'ISO    :  ./build.sh      (20-60 min, ~15 Go, internet requis)
3) Tester en VM        :  ./test-vm.sh bios   puis   ./test-vm.sh uefi
4) Graver sur USB      :  sudo dd if=novaos-amd64.hybrid.iso of=/dev/sdX bs=4M status=progress conv=fsync
   (vérifie /dev/sdX avec lsblk : dd écrase la cible sans confirmation)

En cas d'échec, lis build.log : il indique le paquet ou l'étape fautive.
