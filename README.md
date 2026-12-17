# IAM Lab Portfolio | Aisha Balogun

Hands-on identity and access management (IAM) projects in a personal Microsoft Entra ID and Windows Server lab. This repository documents first-pass lab implementations, observed results, and troubleshooting decisions. It is not a record of production deployments.

## Projects

| Project | Technologies | Demonstrated skills |
| --- | --- | --- |
| [01 · Hybrid identity](01-hybrid-identity.md) | AD DS, DNS, Microsoft Entra Connect, Hyper-V | Directory setup, organizational units, PHS, PTA, synchronization and sign-in troubleshooting |
| [02 · Authentication and Conditional Access](02-authentication-and-conditional-access.md) | Entra ID, Conditional Access, MFA, SSPR, FIDO2 | Authentication controls, recovery, policy testing and sign-in investigation |
| [03 · SCIM user provisioning](03-scim-provisioning.md) | Entra enterprise applications, SCIM, VS Code | Provisioning integration, connectivity verification, user creation and log investigation |
| [04 · Microsoft Graph risk reporting](04-graph-risk-reporting.md) | Microsoft Graph, PowerShell, Entra Identity Protection | App registration, read-only API permissions, CSV reporting and credential cleanup |
| [05 · Device identity lab](05-device-identity.md) | Hyper-V, Windows clients, AD DS, Windows Hello for Business, Entra Kerberos | Domain join and device registration diagnostics; documenting readiness blockers |

## Lab evidence & PowerShell

[View original lab screenshots, troubleshooting notes, and PowerShell script files](EVIDENCE-AND-POWERSHELL.md). The evidence includes redacted Cloud Sync and SCIM provisioning logs and a verified ADSI query. The Graph report script reconstructs previously executed commands; an independent end-to-end rerun is pending.

## Troubleshooting highlights

| Symptom | Investigation and result |
| --- | --- |
| On-premises test users did not appear in Entra ID | Identified a mismatch between the users' OU and the configured sync scope. Moved users into the in-scope OU and validated synchronization. |
| Test account sign-in failed with error 50126 during PTA testing | Traced the issue to inconsistent UPNs, corrected the UPN, ran a delta sync, and verified successful authentication in the sign-in logs. |
| Provisioning integration was unavailable after a lab pause | Noticed the local PowerShell process had closed, restarted the lab service and validated the provisioning connection. |
| Entra risk API queries returned no records | Verified the calls completed without errors, confirmed zero records, and checked the generated CSV. Zero results do not establish that production identities are risk-free. |

## Portfolio notes

- All projects use isolated test identities and a personal lab environment.
- Selected original screenshots and PowerShell command evidence are included. Other lab screenshots and independent rerun results can be added after review and sanitization.
- These projects are lab experience, not employment history. The next step is to repeat each project independently and capture updated evidence.
- No client secrets, personal account details, real tenant identifiers, employer/customer data, or raw logs containing identifiers should be committed.

## In progress

Independent rebuilds; documented break/fix scenarios; PowerShell lifecycle automation; deeper access governance and PAM practice. These are future improvements, not completed achievements.
