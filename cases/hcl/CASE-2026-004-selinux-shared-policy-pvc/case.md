# Shared policy PVC access fails between Admin and Community with SELinux enforcing

Local ID: CASE-2026-004

Status: Draft

HCL case ID: Pending

## Environment

HCL Sametime 12.0.4 Chat-only Single Node managed chart, Rocky Linux 9.8 x86_64, K3s v1.37.2+k3s1 with containerd SELinux integration, and Helm 3.22.1. Host SELinux is enforcing. Admin and Community mount the same `local-path` claim, `sametime-policy-pvc`, using subpath `policy`. This was a non-production learning deployment.

## Observed behavior

After a fresh installation all pods became Ready. Web login nevertheless returned HTTP 401. The test user existed and a direct LDAP bind succeeded. Proxy logs reported a successful user login followed by `policyQueryFailed` and `ST_SERVICE_NONAVAIL`.

## Evidence (sanitized)

- Admin could read the policy files on the shared claim. Community received `Permission denied` on the same subpath, although both containers ran as UID 1000.
- The volume and Admin process had matching SELinux categories. Community had a different category pair.
- Applying the matching category pair to the Community container alone restored policy file access but prevented access to the pod's `/etc/resolv.conf` and `/etc/hosts`. LDAP was reachable by IP, while lookup by service name failed. Proxy reported `ST_ERROR_LDAP_NOT_REACHABLE`.
- Applying the matched level at the Community **pod template** level and removing the container override restored policy-file access, DNS, LDAP TCP connectivity and web login under enforcing SELinux.
- The tested Admin and Community chart templates construct their pod security contexts without a Values setting for `seLinuxOptions`.

## Workaround

For the original running lab, Community inherited the verified Admin/volume SELinux level from its pod template. This live patch used the categories already assigned in that deployment. A subsequent fresh install used a local Helm post-renderer to assign a dedicated shared level to both pod templates. All 15 pods became Ready. Community could read both policy files and resolve the LDAP service, and two test users logged in with SELinux enforcing. No manual deployment patch was required on the fresh install. Upgrade behavior remains unverified.

## Requested investigation

1. Confirm the supported SELinux and shared-volume configuration for Admin and Community, including appropriate storage and labeling behavior on fresh install, pod recreation and chart upgrades.
2. Provide chart-level pod security context values for both consumers, or a single supported setting for a shared SELinux level that applies consistently at pod level. Document how customers should choose and scope the level.
3. Add a validation case with SELinux enforcing that verifies policy file access, LDAP DNS resolution and successful web login after a rollout. Consider surfacing policy access failures separately from invalid credentials and reflecting policy availability in diagnostics or readiness where appropriate.

## Scope and status

This draft reflects one lab investigation. It does not assert support for K3s or Rocky Linux, a generic defect across all storage drivers, or a verified upgrade path. No credentials, full manifests, raw logs or host identifiers are included.
