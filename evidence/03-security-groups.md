# Checkpoint 03 — Security groups

**Date:** 2026-12-31 (Toronto time)

The Intune Groups overview and All groups list show one cloud security group, `LAB-Intune-Users`, with Assigned membership. Group creation is verified. The intended owner is the lab administrator, and the intended member is the fictional employee Alex Morgan; membership and ownership must be verified in the group detail views before relying on them for enrollment scope.

The Windows device pilot group was subsequently created (see below). Raw screenshots are withheld because they contain account or directory object identifiers.

## Membership verification
The `LAB-Intune-Users` Direct members view shows exactly one member, Alex Morgan, with type User and user type Member. The pilot user's membership is verified; group ownership is not yet verified. No object IDs are published.

## Windows device pilot group verification
- `LAB-Windows-Devices` appears in All groups as a Security group with Assigned membership.
- Its Overview shows source Cloud, zero direct members (including zero devices/users) and one owner. This is the desired pre-enrollment baseline.
- Both groups are now established. The exact owner identity was not independently verified on the Owners page.
