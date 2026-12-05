# Proxy reports Ready before Community login path is available

Local ID: CASE-2026-003

Status: Draft

HCL case ID: Pending

## Environment

Sametime 12.0.3 Chat-Only single-node managed chart on a K3s learning lab. Production support eligibility has not been established.

## Observed behavior

After a forced K3s restart with `k3s-killall.sh`, Kubernetes reported the Proxy as Ready before the Proxy had connected to Community. A client login returned HTTP 401 while the Proxy reported that it was not connected to Community and that client login would fail. Once `communityConnected=true` was observed, a later login returned HTTP 200.

This was a forced restart, not an orderly shutdown or host reboot.

## Evidence (sanitized)

Observed on 2026-12-05, CET:

| Time | Observation |
|---|---|
| 20:16:47 | K3s `ExecMainStart` |
| 20:16:54 | K3s active |
| 20:17:11 | Auth listening |
| 20:17:22 | Proxy application started |
| 20:17:49 | Auth login `POST` returned HTTP 401; Proxy not connected to Community |
| 20:18:07 | Proxy Ready, Community 1/2, MUX 0/1 |
| 20:18:58 | Proxy `communityConnected=true` |
| 20:19:09 | Login returned HTTP 200 |

The successful login occurred 142 seconds after K3s `ExecMainStart`, 80 seconds after the failed attempt, and 11 seconds after the confirmed Community connection.

A separate Proxy rollout from 20:10:49 to 20:11:08 took 19 seconds, and the first subsequently observed login succeeded. Its exact login time was not captured.

## Workaround

Wait until the Proxy has established its Community connection before attempting client login. This is an operational observation, not a validated product workaround or readiness contract.

## Requested investigation

Please investigate why Proxy readiness can be reported before the Community-dependent login path is usable and whether the readiness check can include Community connectivity. Please also consider returning HTTP 503 rather than HTTP 401 when the backend is temporarily unavailable, and exposing a clear startup or reconnection message to the client.

The readiness, HTTP status, and user-message proposals have not been implemented or tested in this lab.

## Scope and status

The cause of the delayed Community startup remains unknown. LDAP groups, policies, and caching are unconfirmed hypotheses and are not presented as causes. The Community log has not yet been analyzed for this startup window. Reproduction across multiple restarts is pending. No session IDs, credentials, private host details, or raw logs are included.
