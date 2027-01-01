# Day 1 — Intune endpoint management lab

**Status:** Independent lab tenant, active Intune subscription and MDM authority verified; Entra premium entitlement and endpoint setup pending.

## Prerequisites
- Separate personal test tenant, not a school or employer tenant.
- Active Intune license/trial and an appropriately licensed test user.
- Disposable Windows 11 Pro, Enterprise or Education VM (UEFI, Secure Boot and TPM 2.0 where required); use legal installation media.
- VM on Proxmox with internet access, 2–4 vCPUs, 8 GB RAM and 64+ GB disk, subject to available host resources. Snapshot before configuration.
- Access to Microsoft Intune and Entra admin centers. Secure administrator accounts with MFA; use least privilege and a standard test user for enrollment.

## Milestones
| ID | Task | Success evidence | Status |
|---|---|---|---|
| L01 | Create isolated test tenant and confirm licensing | Licensing/MDM authority verified (redacted) | Verified — [tenant status](../evidence/01-initial-tenant-sign-in.md) |
| L02 | Create one test user and device pilot group | User has eligible license; group membership verified | Verified — [user](../evidence/02-test-user-provisioning.md), [groups](../evidence/03-security-groups.md) |
| L03 | Configure Windows enrollment and enroll test VM | Windows join state and Intune device record match | Not started |
| L04 | Apply device configuration profile to pilot group | Assignment and per-device status verified | Not started |
| L05 | Create and assign Windows compliance policy | Device evaluated; reason for any noncompliance documented | Not started |
| L06 | Deploy an approved test application | App install and Intune status verified | Not started |
| L07 | Run endpoint health script and document a simulated incident | Sanitized report and troubleshooting case | Not started |

## Order of operations
1. Verify licensing and keep administrator recovery access separate. Review trial renewal and billing terms before accepting a trial. Do not use a production account.
2. Prepare and snapshot the disposable VM. Use a valid supported Windows edition.
3. Create a fictional user and a clearly named pilot group. Assign licenses and check group membership.
4. Configure only the intended automatic MDM enrollment scope; join the VM to Entra ID using the test user, then verify enrollment in Intune. If the shortcut is unavailable, use the supported enrollment path for the tenant.
5. Create a Windows settings catalog policy with one reversible setting, e.g., a screen lock timeout if available. Assign only to the pilot group and confirm applied status.
6. Create a simple Windows compliance policy, such as requiring the firewall to be active. Perform sync and record actual results; do not claim success before status is confirmed.
7. Assign an approved test app from the Microsoft Store integration or package an installer obtained from its publisher. Check installation and deployment status, allowing time for cloud processing.
8. Run the read-only script locally on the VM. Document one observed issue or intentionally induced safe failure; distinguish simulated from real incidents.
9. Redact evidence, update the test matrix and commit only sanitized files.
10. Review renewal, optionally remove the lab assignment and VM after evidence is captured, and cancel unused trials according to the portal terms.

## Stretch goals (after day one)
- Windows Autopilot user-driven deployment, subject to licensing and hardware requirements.
- Win32 app packaging and detection rules.
- Windows Update rings and BitLocker policy on a disposable VM only; keep recovery keys private.
- Conditional Access in report-only mode, using a dedicated test scope; never lock out admin recovery accounts.

## References
- [Intune trial setup](https://learn.microsoft.com/en-us/intune/fundamentals/free-trial-sign-up)
- [Microsoft Intune admin center](https://intune.microsoft.com/)
- [Microsoft Entra admin center](https://entra.microsoft.com/)
- [Windows Autopilot requirements](https://learn.microsoft.com/en-us/autopilot/requirements)
- [MD-102 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/md-102)
