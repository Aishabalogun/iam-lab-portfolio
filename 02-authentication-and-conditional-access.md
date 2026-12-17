# Identity Authentication and Conditional Access

**Status:** First-pass guided exercises completed; add sanitized test evidence during independent rebuild.

## Objective

Configure authentication controls for test users and use policy evaluation and sign-in logs to understand allowed and interrupted access.

## Completed work

- Configured and tested Conditional Access policies with a test-user scenario requiring MFA.
- Observed a failed or interrupted test sign-in when required authentication was not completed.
- Reviewed sign-in results to determine how authentication and policy requirements were applied.
- Registered a test user for self-service password reset (SSPR) and successfully validated the registration/reset exercise.
- Registered a FIDO2 security key in the lab tenant.

## Troubleshooting approach

1. Identify the affected test user, resource, client and sign-in context.
2. Check the sign-in result and Conditional Access policy evaluation.
3. Verify policy assignments, conditions and grant controls.
4. Check whether authentication requirements were satisfied already or were still outstanding.
5. Make scoped changes to the lab policy, retest, and document the result.

A sign-in that is already protected by a valid authentication claim may not prompt for MFA again in every case. Always evaluate actual sign-in evidence rather than assuming that a missing prompt means the policy failed.

## Evidence to capture

- A redacted policy configuration and test scope.
- Sign-in log entries showing policy and authentication outcomes.
- Test results for in-scope/out-of-scope users, successful MFA, failed or incomplete MFA, SSPR, and security-key registration.

## Skills demonstrated

Conditional Access, MFA, authentication methods, SSPR, passwordless authentication fundamentals, policy scope, and sign-in troubleshooting.
