locals {
  private_access_rule_list = jsondecode(file(var.private_access_rules_json_file))

  private_access_rule_data = {
    for index, rule in local.private_access_rule_list :
    rule.name => merge(rule, { index = index })
  }
}

resource "cato_private_access_policy" "this" {
  enabled = var.policy_enabled
}

resource "cato_private_access_rule" "all" {
  for_each = local.private_access_rule_data

  action             = each.value.action
  active_period      = try(each.value.active_period, null)
  applications       = try(each.value.applications, null)
  connection_origins = try(each.value.connection_origins, null)
  countries          = try(each.value.countries, null)
  description        = try(each.value.description, null)
  devices            = try(each.value.devices, null)
  enabled            = try(each.value.enabled, null)
  name               = each.key
  platforms          = try(each.value.platforms, null)
  schedule           = try(each.value.schedule, null)
  source             = try(each.value.source, null)
  tracking           = try(each.value.tracking, null)
  user_attributes    = try(each.value.user_attributes, null)
}

resource "cato_private_access_rule_bulk" "this" {
  depends_on = [cato_private_access_policy.this, cato_private_access_rule.all]
  rule_data  = local.private_access_rule_data
}
