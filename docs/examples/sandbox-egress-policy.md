---
title: Sandbox Egress Policy
description: Allow Bing and Google and block Yahoo and AOL from an ACA Sandbox
breadcrumbs:
  - title: Home
    url: /
  - title: Examples
    url: /examples/
---

# Sandbox Egress Policy

The `examples/sandbox_egress_policy` configuration creates a Sandbox Group and
an Ubuntu Sandbox with the native `Azure/aca` provider. Its egress policy
allows outbound traffic to Bing and Google and blocks Yahoo and AOL.

```hcl
egress_policy = {
  default_action = "Deny"
  host_rules = [
    { pattern = "yahoo.com",    action = "Deny" },
    { pattern = "*.yahoo.com",  action = "Deny" },
    { pattern = "aol.com",      action = "Deny" },
    { pattern = "*.aol.com",    action = "Deny" },
    { pattern = "bing.com",     action = "Allow" },
    { pattern = "*.bing.com",   action = "Allow" },
    { pattern = "google.com",   action = "Allow" },
    { pattern = "*.google.com", action = "Allow" },
  ]
}
```

The rules are built from the `allowed_domains` and `blocked_domains`
variables. Each domain gets an apex and a wildcard rule, and deny rules come
first. Requests that match no rule follow `egress_default_action`, which
defaults to `Deny`. Set it to `Allow` to permit everything except the blocked
domains.

The example has no ACA CLI or PowerShell dependency. Its deployed resources are
protected from Terraform destroy until the protection is explicitly removed.
