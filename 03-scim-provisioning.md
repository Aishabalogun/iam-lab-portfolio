# SCIM-Based User Provisioning

**Status:** First-pass guided lab completed.

## Objective

Integrate a test SCIM endpoint with a Microsoft Entra enterprise application and verify the lifecycle provisioning connection and user creation.

## Environment

- Microsoft Entra ID P2 lab environment.
- Microsoft Entra enterprise application provisioning.
- A SCIM sample application used locally through VS Code and PowerShell.
- Synthetic test identities only.

```mermaid
flowchart LR
    E[Entra test users and assignments] --> P[Provisioning service]
    P --> S[SCIM test endpoint]
    S --> U[Target application test user]
    P --> L[Provisioning diagnostics]
```

## Completed work

1. Set up the sample SCIM application in the lab environment.
2. Established the provisioning connection.
3. Successfully tested connectivity and confirmed user creation for test identities.
4. Revisited the environment after a lab pause and investigated an unavailable provisioning connection.
5. Restarted the local service after discovering the PowerShell process had closed.
6. Verified the provisioning connection was working again.

## Troubleshooting lesson

A provisioning failure can originate outside Entra ID: the target application or its local service must be available. Check endpoint availability, authentication, assignments, mappings, and provisioning diagnostics in a controlled order.

## Evidence to capture

- Test connection success result.
- Redacted target test-user record.
- Provisioning log or equivalent diagnostic details.
- A controlled service interruption and successful recovery.

## Skills demonstrated

Enterprise application provisioning, SCIM concepts, integration connectivity, lifecycle management, service availability troubleshooting, and diagnostic validation.

Deprovisioning, custom mapping changes and production-scale integrations are future lab exercises; they are not claimed as completed here.
