# GRUB: laptop brightness fix

Example device: hybrid graphics (NVIDIA GeForce RTX 3050 Laptop + AMD Radeon 660M)

## Steps

1. Edit the GRUB settings:

       sudo vim /etc/default/grub

2. Add `acpi_backlight=native amdgpu.backlight=0` inside the quotes, keeping the existing words:

       GRUB_CMDLINE_LINUX_DEFAULT='nowatchdog nvme_load=YES splash loglevel=3 acpi_backlight=native amdgpu.backlight=0'

3. Apply and reboot:

       sudo grub-mkconfig -o /boot/grub/grub.cfg
       reboot

4. Check, then test the brightness keys:

       cat /proc/cmdline

## Undo

Remove the two parameters, then repeat step 3.

