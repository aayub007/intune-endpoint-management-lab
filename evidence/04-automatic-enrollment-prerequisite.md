# Checkpoint 04 — Automatic enrollment prerequisite

**Date:** 2026-12-31 (Toronto time)

The Windows automatic enrollment page displays a Microsoft Entra ID Premium requirement and does not expose the MDM user scope configuration. The tenant previously showed Entra Free; its Intune Plan 1 trial is active, but that alone is not sufficient for automatic MDM enrollment.

**Status:** Automatic enrollment blocked pending eligible Entra premium entitlement. No enrollment settings changed. The next action is to inspect the premium trial option and its terms; if unavailable, evaluate manual enrollment on the isolated Windows test VM.

Reference: [Microsoft automatic MDM enrollment prerequisites](https://learn.microsoft.com/mem/intune/enrollment/windows-enroll).
