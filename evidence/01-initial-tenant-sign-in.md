# Checkpoint 01 — Initial tenant sign-in

**Date:** 2026-12-31 (Toronto time)  
**Status:** Initial sign-in verified; tenant isolation and enrollment configuration pending.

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
