output "sandbox_group_id" {
  description = "ARM ID of the Sandbox Group."
  value       = module.sandbox_group.id
}

output "sandbox_group_management_endpoint" {
  description = "Regional Sandbox data-plane endpoint."
  value       = module.sandbox_group.management_endpoint
}

output "sandbox_id" {
  description = "Service-generated Sandbox ID."
  value       = aca_sandbox.egress.id
}

output "sandbox_state" {
  description = "Current Sandbox operational state."
  value       = aca_sandbox.egress.state
}

output "sandbox_resource_url" {
  description = "Canonical data-plane resource URL used for import."
  value       = aca_sandbox.egress.resource_url
}

output "egress_policy" {
  description = "Egress policy applied to the Sandbox."
  value       = aca_sandbox.egress.egress_policy
}
