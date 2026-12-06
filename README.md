# Smallest PID 1 System Possible

Loads kernel, prints a message and enters an endless loop.

# How to run

```bash
cd ~/Projects/smallest_pid1
```

First, define kernel.
```bash
# this is for fedora, your linux kernel may exist in a different location
KERNEL=/lib/modules/$(uname -r)/vmlinuz
file $KERNEL
```

Build init
```bash
as -o init.o init.S && ld -o init init.o

mkdir -p rootfs && cp init rootfs/init
(cd rootfs && find . | cpio -o -H newc | gzip) > initramfs.cpio.gz
ls -l initramfs.cpio.gz
```

Then run kernel with that PID 1
```bash
qemu-system-x86_64 -enable-kvm -m 512 -nographic -no-reboot \
    -kernel $KERNEL \
    -initrd initramfs.cpio.gz \
    -append "console=ttyS0 quiet"
```


Output must be like that:
```bash
*** Hello from PID 1! I am your entire userspace. ***
```


To Exit:
`ctrl + a` then `x`
