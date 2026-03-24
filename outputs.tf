locals {
  rules_by_index = {
    for r in values(cato_private_access_rule_bulk.this.rule_data) :
    r.index => r.name
  }
  rule_names = [
    for i in sort(keys(local.rules_by_index)) : local.rules_by_index[i]
  ]
}

output "private_access_policy_enabled" {
  description = "Whether the private access policy is enabled"
  value       = cato_private_access_policy.this.enabled
}

output "private_access_rules" {
  description = "private access rules sorted by index"
  value       = [for name in local.rule_names : cato_private_access_rule.all[name]]
}
