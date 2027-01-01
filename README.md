# Microsoft Intune & Entra ID | Enterprise Endpoint Management Lab

**Project status: In progress — isolated lab tenant and active Intune MDM authority verified; endpoint deployment pending.**

An independent home-lab project designed to simulate a small organization's Windows endpoint onboarding, centralized device administration, security compliance, and IT support workflow. The goal is to gain practical experience with technologies commonly used in desktop support and modern workplace administration.

## Objective

Provision a disposable Windows 11 endpoint, enroll it in Microsoft Intune using a dedicated Microsoft Entra test tenant, apply scoped policies, deploy an approved application, and document actual outcomes and troubleshooting steps.

## Technology stack

| Technology | Purpose |
|---|---|
| Microsoft Intune | Enrollment, device configuration, applications, compliance |
| Microsoft Entra ID | Test identities, security groups and device identity |
| Windows 11 | Managed client endpoint |
| Proxmox VE | Virtual lab infrastructure |
| PowerShell | Read-only endpoint health diagnostics |
| GitHub | Documentation, version control and sanitized test evidence |

## Proposed architecture

```mermaid
flowchart LR
    A[Entra ID test tenant] --> B[Microsoft Intune]
    B -->|Enrollment and policies| C[Windows 11 VM]
    C -->|Status and inventory| B
    D[Proxmox VE] -->|Hosts| C
```

## Progress log

- 2026-12-31: [Independent tenant setup, active Intune MDM authority, and 25-license pool verified](evidence/01-initial-tenant-sign-in.md). Entra premium entitlement and trial expiration remain to be checked.

- 2026-12-31: [Test-user provisioning and Intune license assignment](evidence/02-test-user-provisioning.md); [pilot security groups created and verified](evidence/03-security-groups.md).

## Day-one implementation

- [x] Set up isolated tenant and verify active Intune license pool and MDM authority.
- [ ] Confirm trial expiration and Entra premium entitlement.
- [x] Create pilot user and Windows device groups, license the test user, and verify user membership.
- [ ] Prepare and snapshot a Windows 11 VM.
- [ ] Join the endpoint to Entra ID and enroll in Intune.
- [ ] Configure and verify a Windows configuration profile.
- [ ] Apply and evaluate a compliance policy.
- [ ] Deploy and validate an approved test application.
- [ ] Run the endpoint health script and record troubleshooting evidence.

Follow the [step-by-step lab plan](docs/lab-plan.md). Autopilot, Win32 packaging, update rings and advanced security policies are stretch goals, not completed features.

## Repository guide

| Resource | Description |
|---|---|
| [Lab plan](docs/lab-plan.md) | Prerequisites, ordered implementation, milestones, reference links |
| [Architecture](docs/architecture.md) | Target infrastructure and planned lab inventory |
| [Test results](docs/test-results.md) | Acceptance criteria and actual test-result template |
| [Troubleshooting](docs/troubleshooting.md) | Planned support scenarios and incident record template |
| [Endpoint health script](scripts/Get-EndpointHealth.ps1) | Read-only Windows health summary; test execution pending |
| [Evidence](evidence/README.md) | Sanitization and evidence collection guidance |

## Run the health script (after provisioning the lab VM)

From a PowerShell session in the authorized test endpoint:

```powershell
.\scripts\Get-EndpointHealth.ps1
```

Use the output to investigate and document the endpoint's health. Some queries may need administrative privileges; the script reports unavailable data rather than modifying the system. Review and sanitize all output before publication.

## Safety and scope

This is an independent, isolated practice environment, not an employer production tenant. No real employee accounts or organizational data will be used. All policies will be scoped to test devices and identities; no recovery keys, credentials or raw diagnostic logs will be published. Results will be recorded only after observable verification.

## Author

Aayush Bhujel — IT support and computer engineering technology graduate, building hands-on endpoint administration skills.

## References

- [Microsoft Intune documentation](https://learn.microsoft.com/en-us/intune/)
- [Microsoft Entra documentation](https://learn.microsoft.com/en-us/entra/)
- [MD-102 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/md-102)
