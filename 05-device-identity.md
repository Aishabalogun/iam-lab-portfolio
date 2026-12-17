# Windows Device Identity and Authentication Diagnostics

**Status:** Guided device-identity exercises performed. This page deliberately distinguishes confirmed observations from further validation.

## Objective

Explore the interaction between Windows clients, on-premises Active Directory membership and Entra-integrated device authentication, including Windows Hello for Business and Entra Kerberos lab readiness.

## Completed work and observations

- Set up Windows client virtual machines in Hyper-V and worked through domain join steps.
- Verified a client reported domain membership while Entra join status was not yet established.
- Investigated a DNS configuration issue in the virtual lab.
- Encountered a TPM 2.0 readiness message while exploring Windows Hello for Business on a client.
- Worked through Windows client operating-system and domain connectivity issues.
- Observed failed sign-in and account lockout behavior in the test environment.

## Diagnostic approach

1. Check the client operating system and virtualization prerequisites.
2. Validate DNS configuration and reachability of directory services.
3. Verify domain membership and device registration status independently.
4. Check TPM readiness and relevant authentication prerequisites.
5. Validate the desired sign-in behavior and capture logs before marking an end-to-end configuration complete.

## Evidence to capture

- Redacted device join status and relevant diagnostic output.
- DNS configuration checks and troubleshooting notes.
- Device authentication readiness and a successful end-to-end sign-in test, if validated.

## Skills demonstrated

Windows client and server administration, device-identity fundamentals, directory diagnostics, DNS troubleshooting, authentication readiness assessment.

This project does not claim a fully verified Windows Hello for Business cloud Kerberos trust deployment without independent end-to-end evidence.
