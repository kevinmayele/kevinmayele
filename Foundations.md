# From a live USB to a rack server

## March 2026 · Operating systems and computers (INF1074)

I booted Ubuntu from a USB drive to see what I could diagnose before relying on the installed operating system. The live desktop opened, the wireless adapter listed nearby networks, and the file manager exposed storage locations. Seeing available networks confirmed that Ubuntu recognized the adapter. It did not establish that the machine could reach the internet.

This exercise gave me a practical starting point for support work. Before attempting file recovery, I can check whether a separate operating system boots and whether it can see the storage device. I documented file access; I did not perform a recovery of lost data.

## Summer 2026 · Physical server installation (INF1092)

In a team lab, we installed Windows Server 2022 Datacenter on an HP ProLiant DL360 G6. We checked memory, drives, power supplies and cabling before booting the installer. After setup, we signed in locally, checked that the server started correctly and tested network connectivity.

The two labs taught me to narrow a fault by testing one dependency at a time. A working desktop, visible storage and a usable network connection each answer a different question.

## Lab evidence

![Ubuntu Files showing the home directory and two storage volumes](evidence/ubuntu-storage.png)

**Winter · Live Ubuntu.** Files lists two storage volumes in its sidebar and opens the home directory. This was my starting point for assessing access to storage.

![Lab monitor showing the Windows Server 2022 Datacenter desktop](evidence/windows-desktop.jpg)

**Summer · Physical server lab.** Our team photographed the desktop after installation. The edition is visible in the lower-right corner of the screen.
