# Lab evidence and PowerShell

These are genuine screenshots captured during the original guided IAM labs. Identifiers have been covered with opaque redactions; the diagnostic text, status and relevant commands/outputs remain visible. The Cloud Sync screenshots relate to a separate Cloud Sync troubleshooting exercise, not the earlier Entra Connect Sync success. The SCIM screenshots demonstrate an update and a no-change skip, not a create or delete.

## 1. Cloud Sync: investigate ResourceNotFound (December 1, 2026)

**Observed error:** Entra provisioning could not locate a source object or the object may have been out of scope. The error alone does not prove the cause.

![Cloud Sync import details, ResourceNotFound](cloud-sync-resource-not-found.png)

**Investigation:** A PowerShell lookup found the synthetic test account in the Cloud Sync-Lab OU. The ADSI search independently returned its distinguished name; the domain suffix and console profile have been redacted.

![AD object fields and OU](cloud-sync-ad-object-lookup.png)

![ADSI search command and returned distinguished name](cloud-sync-adsi-query.png)

- [Get-LabADObjectDN.ps1](Get-LabADObjectDN.ps1): contains the exact read-only command shown in the screenshot. Command execution verified in the original lab; the standalone file is a reproduction and has not been rerun.
- **Interpretation:** The account exists in AD. Check the configured provisioning scope and source-object resolution before changing synchronization configuration. These images do not establish an end-to-end successful Cloud Sync run.

## 2. SCIM: provisioning log analysis (September 21, 2026)

**Observed:** An update from Microsoft Entra ID to the test SCIM application completed successfully.

![SCIM update succeeded](scim-update-success.png)

The later operation was skipped.

![SCIM success and skipped operations](scim-success-and-skipped.png)

The detailed steps show successful import, matching and scope evaluation. The operation returned `EntrySynchronizationSkip`, with `RedundantExport` as the reason: the source and target already matched.

![Skipped operation details showing RedundantExport](scim-redundant-export-details.png)

**Interpretation:** A skipped provisioning event is not necessarily a failure. Check the step details before troubleshooting connectivity or changing mappings.

## 3. Microsoft Graph identity risk reporting (December 8, 2026)

- [Get-LabIdentityRiskReport.ps1](Get-LabIdentityRiskReport.ps1): packages the commands from the previously completed guided lab into a reusable script with secure interactive secret entry, process-scoped authentication, read-only queries, count-only CSV output and cleanup.
- Original lab records confirm two successful Graph queries, 0 risky users, 0 risk detections, and a verified CSV report. The temporary app secret was deleted after testing.
- The exact newly packaged script has **not** been rerun end to end. No original Graph screenshot or CSV artifact was recovered; the recorded results below are a narrative, not a recreated output file or screenshot.

| Verification | Original lab result |
| --- | --- |
| App-only Graph connection | Successful |
| Get-MgRiskyUser -All | 0 records; no reported error |
| Get-MgRiskDetection -All | 0 records; no reported error |
| CSV export and import | Verified |
| Temporary credential | Deleted |

Zero records do not prove that a tenant is safe or that risk detection is fully configured.

### Independent retest

Use an isolated personal Microsoft Entra lab tenant with the required licensing and lab-only app registration. The two Graph application permissions are `IdentityRiskyUser.Read.All` and `IdentityRiskEvent.Read.All`; they require admin consent. The original client secret was deleted, so a fresh short-lived lab credential is needed if this exact authentication method is used again. Never paste that secret into chat or commit it. Prefer a certificate or an appropriate managed identity for longer-lived automation.

In a fresh PowerShell session with the Authentication and Identity.SignIns Microsoft Graph modules installed:

```powershell
.\Get-LabIdentityRiskReport.ps1
```

Enter the lab-only IDs and secret at the prompts. Verify the returned CSV summary counts; record actual results and any errors rather than assuming zero. Delete the temporary lab credential after testing; keep the report private. Only add sanitized screenshots showing counts and CSV verification.

Reference documentation: [Graph authentication](https://learn.microsoft.com/en-us/powershell/microsoftgraph/authentication-commands), [Get-MgRiskyUser](https://learn.microsoft.com/en-us/powershell/module/microsoft.graph.identity.signins/get-mgriskyuser), and [Graph permission reference](https://learn.microsoft.com/en-us/graph/permissions-reference).

## Evidence integrity

The original screenshot files were not modified. This repository contains only flattened, redacted copies. No secret, live tenant ID, real customer data, or raw risk record belongs in the portfolio.
