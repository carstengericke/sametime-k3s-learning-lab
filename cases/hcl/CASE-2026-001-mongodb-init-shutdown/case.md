# MongoDB init container hangs after initialization

Local ID: CASE-2026-001 | Status: Draft | HCL case ID: Pending

## Environment

HCL Sametime 12.0.3; chat-only single-node managed Helm chart; embedded MongoDB image mongo:7.0 (exact patch/digest not recorded); K3s v1.37.2+k3s1; Ubuntu 26.04.1 LTS; containerd 2.3.7-k3s1. HCL images imported locally into containerd. HCL support status for this platform combination has not been verified.

## Observed behavior

On 5 December 2026, database initialization reached its final message, but the init container remained active. The main MongoDB container could not start and dependent Sametime services repeatedly failed their initialization.

## Evidence

**** Initialization complete
sh: 25: kill: Permission denied

The init script attempted to terminate the MongoDB process gracefully and then waited for it to exit.

Process inspection: PID 1 (shell) and PID 9 (mongod) both ran as root. Pod securityContext was {}; no explicit init-container securityContext was returned.

## Workaround

Executed against the running init container:

kubectl exec -n sametime deployment/sametime-mongo \
  -c init-mongo -- mongosh --quiet --eval \
  'db.adminCommand({shutdown: 1})'

The exec returned exit code 137. MongoDB subsequently became 1/1 Running, followed by admin, auth, annotations, search and proxy becoming 1/1 Running. No chart or security settings were changed. The exact cause of exit 137 and whether shutdown was fully graceful remain unverified.

## Requested investigation

Please investigate the SIGTERM permission failure and confirm supported platform versions. Consider a native MongoDB shutdown command as an alternative or fallback, with explicit error handling, bounded waiting, and validation of successful initialization. Please provide a supported fix or workaround.

## Scope and status

Workaround observed on one lab installation; root cause unresolved. Restart behavior, persistence and reproducibility on an empty database have not been tested. OpenLDAP and file storage issues remain separate. No support case has yet been submitted.

## Additional evidence (2026-12-05)

A separate Bitnami OpenLDAP container exhibited two permission-denied kill calls during initialization. Matching kernel audit entries show AppArmor denying SIGTERM from setup.sh under cri-containerd.apparmor.d to a stacked peer profile. This supports a shared runtime/security interaction hypothesis. Direct process correlation for the MongoDB failure remains outstanding. Please assess robust initialization error handling and supported runtime configurations.
