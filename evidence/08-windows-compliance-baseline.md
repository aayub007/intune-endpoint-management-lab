# Windows compliance baseline

Date: January 1, 2027 (Eastern time)

## Configuration verified

Policy: `LAB-WIN-Compliance-Baseline` (Windows 10/11 compliance policy). Description: Baseline security compliance requirements for corporate Windows endpoints.

| Setting | Value |
|---|---|
| BitLocker | Require |
| Secure Boot | Require |
| Code integrity | Require |
| Minimum OS version | 10.0.26100.0 |
| Data storage encryption | Require |
| Firewall | Require |
| TPM | Require |
| Antivirus | Require |
| Antispyware | Require |
| Microsoft Defender Antimalware | Require |
| Defender security intelligence current | Require |
| Real-time protection | Require |
| Noncompliance action | Mark immediately |

The minimum OS version is a deliberately selected Windows 11 lab baseline, not a current cumulative-update baseline. Custom compliance, Configuration Manager compliance, password settings, Defender for Endpoint risk scoring and WSL controls were left unconfigured. The review screen identified the included group `LAB-Windows-Devices` as Active with one device and no exclusions or filters.

## Initial verification

The policy creation was confirmed by its monitor page. At 12:19 AM, the pilot device completed a remote sync with no policy or application updates reported. At 12:20 AM the device compliance report listed no policies; at 12:25 AM the policy monitor showed zero evaluated devices. Assignment propagation and evaluation remain pending. Do not infer successful compliance from the device's pre-existing green badge. Next: confirm saved assignment, allow propagation, sync, inspect per-setting results, and remediate confirmed failures.

Reference: [Windows compliance settings](https://learn.microsoft.com/en-us/intune/device-security/compliance/ref-windows-settings).
