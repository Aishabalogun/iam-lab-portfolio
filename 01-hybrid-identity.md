# Hybrid Identity: Active Directory to Microsoft Entra ID

**Status:** First-pass guided lab completed; independent rebuild planned.

## Objective

Build a small on-premises directory in a virtual lab, synchronize selected identities to Microsoft Entra ID, and compare password hash synchronization (PHS) and pass-through authentication (PTA).

## Environment

- Windows Server virtual machines and Windows client VMs on Hyper-V.
- AD DS and DNS on a domain controller; a separate member server for Entra Connect.
- A dedicated Employees organizational unit (OU) and synthetic test accounts.
- Microsoft Entra Connect Sync and a lab Entra tenant.

```mermaid
flowchart LR
    U[Test users in scoped AD OU] --> AD[AD DS and DNS]
    AD --> SYNC[Entra Connect Sync]
    SYNC --> E[Microsoft Entra ID]
    E --> LOG[Provisioning and sign-in logs]
```

## What was completed

1. Created the virtual domain environment and configured directory and DNS services.
2. Created an Employees OU and test users.
3. Installed Entra Connect using express settings and enabled password hash synchronization.
4. Investigated a failure to synchronize users; corrected OU placement and confirmed the accounts appeared in the cloud.
5. Configured PTA on the member server and verified an active agent.
6. Investigated a test sign-in failure, corrected the UPN mismatch, ran delta synchronization, and validated a successful PTA sign-in.
7. Returned the authentication configuration to PHS after PTA testing.

## Troubleshooting case 1: Missing synchronized users

| Stage | Observation |
| --- | --- |
| Symptom | Test accounts were not visible in Entra ID. |
| Diagnosis | Their OU was outside the configured sync scope. |
| Remediation | Moved the accounts to the in-scope Employees OU, then synchronized. |
| Verification | Cloud users appeared; provisioning evidence was checked. |
| Lesson | Check object eligibility, source identity attributes, OU filtering and synchronization results before changing unrelated configuration. |

## Troubleshooting case 2: PTA error 50126

| Stage | Observation |
| --- | --- |
| Symptom | A test user could not authenticate during PTA validation. |
| Diagnosis | On-premises and cloud sign-in identifiers did not match as expected. |
| Remediation | Corrected the UPN and performed a delta sync. |
| Verification | The test sign-in succeeded and the log showed Pass-through Authentication. |
| Lesson | Error 50126 is not proof of a UPN mismatch in every case; use logs and identity attributes to establish the cause. |

## Evidence to capture during the independent rebuild

- AD OU and synthetic users (redact unnecessary identifiers).
- Entra Connect sync configuration and successful user synchronization.
- Active PTA agent status and sanitized failed/successful sign-in details.
- A diagram of the lab and a short incident summary.

## Skills demonstrated

AD DS, DNS, identity lifecycle fundamentals, hybrid identity, OU scoping, PHS, PTA, log interpretation, root-cause analysis.
