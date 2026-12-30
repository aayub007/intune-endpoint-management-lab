# Endpoint troubleshooting diary

Each case below is a planned exercise, not a completed incident. Reproduce only on the disposable test endpoint.

## Suggested scenarios
- **Enrollment missing:** Check license, enrollment restrictions, MDM user scope, network reachability and local join diagnostics. Run `dsregcmd /status` locally; do not publish its raw output.
- **Configuration pending:** Verify pilot group assignment, sync from the device, and review policy status and conflicting settings.
- **Application not installing:** Validate assignment, device eligibility, installer/detection configuration when applicable, and relevant logs locally.

## Incident record template
- Incident ID:
- Real lab issue or intentionally simulated exercise:
- Environment:
- Symptom and expected behavior:
- Diagnostic actions and evidence:
- Root cause (confirmed or suspected):
- Corrective action:
- Verification after change:
- Status and next steps:

Never include full event logs, authentication tokens, personal account details, or enrollment identifiers in public evidence.
