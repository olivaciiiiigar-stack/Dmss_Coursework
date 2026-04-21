#!/usr/bin/env bash
set -euo pipefail

# Rebuild DTB from DTS so U-Boot uses the correct verification key.
dtc -I dts -O dtb dmss_board.dts -o dmss_board_rebuilt.dtb

qemu-system-aarch64 \
	-nographic \
	-smp 4 \
	-m 5G \
	-machine virt,virtualization=on \
	-cpu cortex-a57 \
	-bios u-boot.bin \
	-device loader,file=dmss_board_rebuilt.dtb,addr=0x10c308 \
	-device loader,file=archlinux_fit.itb,addr=0x40200000 \
	-device virtio-blk-device,drive=hd0 \
	-drive file=encrypted_filesystem.img,format=raw,if=none,id=hd0
