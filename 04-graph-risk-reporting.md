# Microsoft Graph Identity Protection Reporting

**Status:** First-pass guided lab completed on December 8, 2026.

## Objective

Use a Microsoft Graph application identity and PowerShell to read identity risk information and produce a CSV summary without granting write permissions.

## Completed work

- Registered a single-tenant application in Microsoft Entra ID for identity risk reporting.
- Assigned application permissions `IdentityRiskEvent.Read.All` and `IdentityRiskyUser.Read.All` and granted administrator consent.
- Installed and used Microsoft Graph PowerShell modules for authentication and identity queries.
- Created a temporary client secret for lab authentication and deleted it after the exercise.
- Executed queries for risk detections and risky users.
- Verified that both queries completed without reported errors and returned zero records.
- Verified the generated CSV summary report.

```mermaid
flowchart LR
    A[App registration] --> B[Microsoft Graph authentication]
    B --> C[Read-only risk queries]
    C --> D[PowerShell summary]
    D --> E[CSV output]
```

## Observed result

| Check | Result |
| --- | --- |
| Risk detections query | 0 records |
| Risky users query | 0 records |
| CSV summary | Verified |
| Temporary app credential | Deleted |

The values above describe this particular test session. An empty result is not evidence that all identities are secure; it may reflect available data, the tested tenant, or configuration.

## Security practices

- Use only the permissions needed for read-only reporting.
- Never commit application secrets, tokens, real tenant IDs, or identifiable raw risk records to a public repository.
- Delete unused temporary credentials and review the app registration's remaining consent and access.
- Prefer certificate-based or other appropriate managed authentication for future automation exercises.

## Evidence to add

- Sanitized permission and consent confirmation.
- An independently recreated and tested PowerShell script (no embedded credentials).
- A sanitized CSV example with clearly labeled simulated data or the verified zero-count result.
- Cleanup confirmation.

## Skills demonstrated

App registrations, least privilege, API permissions, Microsoft Graph, PowerShell, reporting, and credential hygiene.
