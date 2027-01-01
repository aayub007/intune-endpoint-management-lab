# Checkpoint 01 — Initial tenant sign-in

**Date:** 2026-12-31 (Toronto time)  
**Status:** Initial tenant setup and Intune MDM authority verified; premium entitlement, trial expiration and endpoint enrollment pending.

## Observation
- A newly created lab-domain account successfully accessed the Microsoft 365 admin center.
- The dashboard's user list displayed an Intune license assigned to that account.
- The organization display label needs to be reconciled with the intended isolated lab tenant before any administrative changes.
- Trial expiration, Entra premium entitlement, and MDM authority have not yet been verified.

## Evidence handling
The original screenshot contains a full administrative sign-in identifier and unrelated browser details. It is intentionally not published. This entry is a sanitized observation of the screenshot, not a fabricated screenshot or an assertion that endpoint enrollment has occurred.

## Next validation
Confirm the active tenant's primary domain, organization identity, and licensing in the appropriate admin portals. Proceed with test user/group creation only after isolation is verified.

## Follow-up: Entra portal inspection
- The account reached the Entra dashboard with Global Administrator listed.
- The displayed primary domain begins with the expected independently created lab-domain name; the dashboard lists one user, zero groups, zero devices, and zero apps.
- Entra Connect is disabled. The displayed Entra plan is Free; premium entitlement is not confirmed. Automatic enrollment requires Entra P1/P2 or an eligible premium trial.
- The organization display name still needs correction before proceeding. Verify the full primary domain and change only the independently created lab tenant's display name.
- The raw screenshot is not published because it contains account and directory identifiers.

## Follow-up: Tenant display name
- The Entra tenant properties page showed the intended lab domain in the administrator context.
- The display name was changed to Aayush IT Lab; the portal returned a successful tenant-properties update notification.
- Tenant country/region is Canada. The portal header may retain the previous display name until it refreshes.
- No endpoint, additional user, group, or policy has been provisioned yet.
- Screenshot withheld from the public repository because it contains administrator contact details and tenant identifiers.

## Follow-up: Intune admin center
- The Intune home page displays the updated lab organization name, Aayush IT Lab.
- The account status is Active, and service health is Healthy.
- The initial dashboard shows zero noncompliant devices, connector errors, configuration errors/conflicts, and client app installation failures. These are initial dashboard counts, not completed device tests.
- Next check: tenant status, MDM authority, license availability, and trial entitlement.

## Follow-up: Intune tenant status — checkpoint verified
| Field | Observed value |
|---|---|
| MDM authority | Microsoft Intune |
| Account status | Active |
| Tenant location | North America |
| Total Intune licenses | 25 |
| Licensed users | 1 |
| Enrolled devices | 0 |

The full tenant domain matched the newly created lab domain. This verifies initial tenant configuration and its Intune license pool; it does not verify Entra premium licensing or any enrolled endpoint. The original screenshot is not published because it contains the administrative identity and domain.
