# Windows VM provisioning

Date: 2026-12-31 (Toronto time)

The Proxmox creation task finished with status OK. VM 101 (`LAB-WIN11-02`) exists and is powered off.

| Component | Configuration |
|---|---|
| CPU | 1 socket, 4 cores, host CPU type |
| Memory | 8 GiB, ballooning disabled |
| Disk | 80 GiB SCSI, VirtIO SCSI single, discard and IO thread enabled |
| Firmware | OVMF UEFI, q35, pre-enrolled Secure Boot keys |
| TPM | Virtual TPM 2.0 |
| Network | VirtIO on bridged network, firewall flag enabled |
| Guest agent | Enabled on hypervisor; guest software not installed |

Windows installation media and VirtIO drivers are pending. No guest OS installation or Intune enrollment has occurred. Host addresses and unrelated VM details omitted.

## Installation and driver troubleshooting

- Both Windows installation and VirtIO driver ISOs were attached.
- Windows Setup booted successfully; initially no installation disk was listed.
- Loading the VirtIO SCSI driver from `vioscsi/w11/amd64` resolved storage discovery; screenshot verified the 80 GB unallocated disk.
- Windows reached initial setup (OOBE), where the VirtIO network adapter was not yet usable. NetKVM driver installation was advised; operator subsequently confirmed network connectivity and Windows checking for updates. Exact network driver installation output was not supplied.
- Windows edition, activation, completed OOBE and Intune enrollment remain pending verification.
