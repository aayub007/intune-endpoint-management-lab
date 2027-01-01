# Checkpoint 04 — Automatic enrollment prerequisite

**Date:** 2026-12-31 (Toronto time)

The Windows automatic enrollment page displays a Microsoft Entra ID Premium requirement and does not expose the MDM user scope configuration. The tenant previously showed Entra Free; its Intune Plan 1 trial is active, but that alone is not sufficient for automatic MDM enrollment.

**Status:** Automatic enrollment blocked pending eligible Entra premium entitlement. No enrollment settings changed. The next action is to inspect the premium trial option and its terms; if unavailable, evaluate manual enrollment on the isolated Windows test VM.

Reference: [Microsoft automatic MDM enrollment prerequisites](https://learn.microsoft.com/mem/intune/enrollment/windows-enroll).

## Follow-up — Premium trial activation
The user activated the offered Microsoft Entra ID P2 trial and the automatic MDM enrollment configuration page subsequently loaded. The screenshot shows the current MDM scope as None, default Microsoft service URLs populated, and WIP scope as None. The previous premium-feature blocker is resolved at the portal level. Test-user P2 license assignment and the scoped configuration still require verification.

## Pilot enrollment configuration
- MDM user scope: Some; screenshot shows one selected group (intended target: `LAB-Intune-Users`; group name not visible in the screenshot).
- Default Microsoft MDM URLs retained; disable MDM enrollment toggle set to No.
- WIP scope: None.
- Operator confirmed saving the configuration. Persisted settings and exact group membership selection have not yet been independently verified after saving.
- Next: assign Entra ID P2 to the pilot employee, then enroll an isolated Windows test device.
