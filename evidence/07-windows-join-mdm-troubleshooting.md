# Windows Entra join and MDM troubleshooting

Date: 2026-12-31 (Toronto time)

Windows 11 Education (build 26200) installation and OOBE completed. System Information shows UEFI, Secure Boot On, 8 GB RAM, and a signed-in Entra lab employee. `dsregcmd /status` shows DeviceAuthStatus SUCCESS, TpmProtected YES, and the intended lab tenant. MdmUrl, MdmTouUrl and MdmComplianceUrl are empty. Operator reports remaining join values appear correct; the AzureAdJoined field itself is not included in the supplied screenshot.

Diagnosis: Entra device authentication succeeded, but Intune automatic enrollment is not verified. Empty MDM URL fields warrant reviewing persisted enrollment scope and the employee's group and license assignments. No destructive rejoin was attempted. Identifiers and screenshots with secrets/unique identifiers omitted.

Reference: [Microsoft dsregcmd troubleshooting](https://learn.microsoft.com/entra/identity/devices/troubleshoot-device-dsregcmd).

## Suspected root cause identified
Operator clarified that the automatic MDM enrollment configuration had not been saved, superseding the earlier operator confirmation in checkpoint 04. Persisting the intended pilot scope and retesting enrollment are pending; resolution has not yet been demonstrated.
