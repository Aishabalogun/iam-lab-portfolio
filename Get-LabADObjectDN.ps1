<#
.SYNOPSIS
Read the distinguished name of the synthetic Cloud Sync test account.
.NOTES
The single command below was executed successfully in the guided Windows AD lab on
2026-12-01. The original console screenshot is included in the evidence index.
This standalone file reproduces that command; it has not been independently rerun.
Run on a domain-joined Windows lab host that can query the lab directory.
This is a read-only search for the synthetic lab account cloudtest01.
#>
([adsisearcher]"(sAMAccountName=cloudtest01)").FindOne().Properties["distinguishedname"]
