# Windows Entra join and MDM troubleshooting

Date: 2026-12-31 (Toronto time)

Windows 11 Education (build 26200) installation and OOBE completed. System Information shows UEFI, Secure Boot On, 8 GB RAM, and a signed-in Entra lab employee. `dsregcmd /status` shows DeviceAuthStatus SUCCESS, TpmProtected YES, and the intended lab tenant. MdmUrl, MdmTouUrl and MdmComplianceUrl are empty. Operator reports remaining join values appear correct; the AzureAdJoined field itself is not included in the supplied screenshot.

Diagnosis: Entra device authentication succeeded, but Intune automatic enrollment is not verified. Empty MDM URL fields warrant reviewing persisted enrollment scope and the employee's group and license assignments. No destructive rejoin was attempted. Identifiers and screenshots with secrets/unique identifiers omitted.

Reference: [Microsoft dsregcmd troubleshooting](https://learn.microsoft.com/entra/identity/devices/troubleshoot-device-dsregcmd).

## Suspected root cause identified
Operator clarified that the automatic MDM enrollment configuration had not been saved, superseding the earlier operator confirmation in checkpoint 04. Persisting the intended pilot scope and retesting enrollment are pending; resolution has not yet been demonstrated.

## Retest — MDM discovery restored
After correcting and saving the pilot MDM scope, the second `dsregcmd /status` capture confirms AzureAdJoined YES, EnterpriseJoined NO, DomainJoined NO, TpmProtected YES and DeviceAuthStatus SUCCESS. MdmUrl, MdmTouUrl and MdmComplianceUrl are now populated with the default Microsoft services. This resolves the missing MDM discovery metadata symptom and confirms a cloud-only Entra joined endpoint. Actual Intune management remains unverified until the portal shows the device managed by Intune and a check-in. Windows guest still has its generated hostname; planned lab rename pending.

## Manual enrollment follow-up
The existing work connection initially lacked an Info button. Connecting the same pilot account prompted for an MDM server because discovery failed; the official `enrollment.manage.microsoft.com` hostname was supplied. Subsequent screenshots show a separate MDM connection using the lab employee account (its display label retains the original organization name), and a single Entra device record reporting Microsoft Intune as MDM and compliance Yes. Intune All devices still displayed zero endpoints at the time of capture. Management inventory/check-in and confirmation of the MDM connection's tenant are pending; no custom compliance policy has been tested. Next: inspect connection details, initiate sync, refresh management inventory.

## Enrollment verified

On December 31, 2026 (Eastern time), Windows reported a successful MDM sync at 11:43 PM. By 11:46 PM the lab tenant's Intune overview and All devices inventory showed one Windows device. The managed device record confirmed Intune management, the pilot employee as primary user, personal ownership, a QEMU virtual machine, and a recent 11:46 PM check-in. The portal reported Compliant, but no custom device compliance or configuration policy had yet been verified. The device-side MDM label retained the former organization name; the managed inventory and pilot account establish that the lab tenant can manage this endpoint. The observed inventory delay resolved after manual enrollment and sync; its precise backend cause is unverified.

Next: verify corporate ownership classification, add the device to the pilot group, and test explicit compliance and configuration policies.

## Remote device actions verified

The pilot endpoint was reclassified from Personal to Corporate. Intune management name was set to `LAB-WIN11-02`. Intune Device action status showed both the remote rename and restart as Complete; Windows System Information independently confirmed the new system name, UEFI mode and Secure Boot On. At capture the Intune device header still showed its prior hostname, so inventory name refresh remained pending. Corporate classification and remote management were verified on December 31, 2026. Custom policies are not yet deployed or verified.

## Pilot device group verified

On January 1, 2027, the `LAB-Windows-Devices` group showed one direct member, `LAB-WIN11-02`, of type Device. The renamed hostname was also visible in the group directory. The device group provides a narrowly scoped target for device-based policies, separate from the user group that controls pilot enrollment eligibility. No compliance or configuration policy has yet been verified as assigned or applied.
