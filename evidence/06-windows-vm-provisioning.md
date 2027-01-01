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
