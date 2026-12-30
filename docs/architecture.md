# Proposed architecture

This diagram describes the target environment, not deployed infrastructure.

```mermaid
flowchart TD
    A[Dedicated Microsoft Entra test tenant] --> B[Test user and pilot group]
    A --> C[Microsoft Intune]
    B --> C
    C -->|Enrollment, configuration, apps, compliance| D[Windows 11 test VM]
    E[Proxmox VE host] -->|Hosts| D
    D -->|Device status| C
    D -->|Sanitized diagnostic summary| F[GitHub documentation]
```

## Inventory (planned)
| Logical component | Purpose | Status |
|---|---|---|
| LAB-ENTRA | Isolated identity tenant | Not provisioned |
| LAB-ENDPOINT-PILOT | Test policy scope | Not created |
| LAB-USER-01 | Standard licensed test identity | Not created |
| LAB-WIN11-01 | Disposable Windows endpoint | Not provisioned |

The labels above are illustrative; do not commit actual tenant identifiers, hardware hashes, device serial numbers, addresses, or recovery keys.
