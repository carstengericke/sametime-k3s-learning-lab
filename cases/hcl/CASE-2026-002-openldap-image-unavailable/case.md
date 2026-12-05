# Embedded OpenLDAP image unavailable in Sametime 12.0.3 managed chart

## Environment
Sametime 12.0.3 Chat-Only single-node managed chart, Ubuntu laptop, K3s learning lab. Production support eligibility has not been established.

## Issue
The embedded OpenLDAP deployment hardcodes `docker.io/bitnami/openldap:latest` and `imagePullPolicy: Always`. The image pull returned NotFound and the pod entered ImagePullBackOff.

## Reproduction and workaround
Install the managed chart with embedded OpenLDAP enabled. Inspect pod events. In our lab, pulling `docker.io/bitnamilegacy/openldap:2.6.10` succeeded. A strategic merge patch changed the image and pull policy to IfNotPresent. The rollout succeeded; administrator bind and LDAP search returned both sample users.

The first initialization also reported `kill: Permission denied` in `/opt/bitnami/scripts/libservice.sh` line 64 and exited with code 1. A container restart recovered. A similar signal failure occurred in MongoDB initialization; the underlying runtime cause remains under investigation.

## Requested improvements
Please provide a supported, maintained image reference, configurable repository/tag/digest and pull policy through Helm values, and validate external image availability for supported releases. Please clarify supported alternatives and investigate robust initialization error handling. The legacy image is a lab workaround, not a production recommendation.
