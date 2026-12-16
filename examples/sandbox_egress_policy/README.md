# Sandbox egress policy: allow and block domains

This example creates a rich-preview Sandbox Group and an Ubuntu Sandbox whose
egress policy allows outbound traffic to Bing and Google and blocks Yahoo and
AOL.

Defaults:

- resource group: `tf-aca-22`
- region: `swedencentral`
- Sandbox Group: `aca-sbox-egress-policy`
- public image: `ubuntu`

## Egress policy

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

The example builds these rules from the `allowed_domains` and
`blocked_domains` variables:

- Each domain gets an apex rule and a wildcard rule, so `google.com`,
  `www.google.com` and `mail.google.com` all match.
- Deny rules are listed first. A blocked domain stays blocked even if it is
  also added to `allowed_domains`.
- `default_action = "Deny"` blocks every destination without a rule. With the
  default, the Sandbox can't reach package mirrors or other sites either. Add
  them to `allowed_domains` if the workload needs them.
- Set `egress_default_action = "Allow"` to allow everything except the blocked
  domains. The explicit Yahoo and AOL deny rules still apply.

The provider updates `egress_policy` in place. `allow_resume_for_updates = true`
lets Terraform resume a suspended Sandbox to apply a policy change.

See
[Egress policies for Azure Container Apps Sandboxes](https://learn.microsoft.com/azure/container-apps/sandboxes-egress-policies)
for rule evaluation and the `rules` attribute, which matches on host, path and
HTTP method.

## Prerequisites

- Terraform 1.11 or newer.
- Azure CLI authenticated to the target subscription.
- The `Azure/aca` preview provider, installed as described in
  [`../../provider/README.md`](../../provider/README.md).
- Permissions to create resource groups, Sandbox Groups, role assignments,
  and data-plane Sandboxes.

## Deploy

```powershell
terraform init
terraform plan -var "subscription_id=<subscription-id>" -out tfplan
terraform apply tfplan
```

Override the domain lists without editing the example:

```powershell
terraform plan `
  -var "subscription_id=<subscription-id>" `
  -var 'allowed_domains=["bing.com","google.com","github.com"]' `
  -var 'blocked_domains=["yahoo.com","aol.com"]'
```

The Sandbox and Sandbox Group are protected from Terraform destroy. Remove the
`prevent_destroy` lifecycle rule and disable the group lock only when explicit
cleanup is intended.

## Inputs

| Name | Description | Default |
|------|-------------|---------|
| `subscription_id` | Azure subscription GUID | required |
| `resource_group_name` | Resource group name | `tf-aca-22` |
| `location` | Azure region | `swedencentral` |
| `sandbox_group_name` | Sandbox Group name | `aca-sbox-egress-policy` |
| `sandbox_name` | Sandbox name | `egress-ubuntu` |
| `egress_default_action` | Action for requests that match no rule | `Deny` |
| `allowed_domains` | Domains, and their subdomains, to allow | `["bing.com", "google.com"]` |
| `blocked_domains` | Domains, and their subdomains, to block | `["yahoo.com", "aol.com"]` |
