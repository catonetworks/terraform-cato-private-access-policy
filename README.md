# Cato Networks Private Access Policy Terraform Module

This module manages access policy rules for private applications.

- *Note: This feature is currently in Early Availability (EA) and has been rolled out to a limited set of customer accounts for testing and validation purposes.*

## Dependencies
The policy rules refer to private applications that must exist before a rule can be applied.
See https://registry.terraform.io/modules/catonetworks/private-app/cato module for more information.

## Usage

```hcl
module "private_access_policy" {
  # depends_on                     = [module.private_apps]
  source = "catonetworks/private-access-policy/cato"

  policy_enabled                 = true
  private_access_rules_json_file = "${path.module}/data/private-access-rules.json"
}


output "private_access_policy_enabled" {
  value = module.private_access_policy.private_access_policy_enabled
}

output "private_access_rules" {
  value = [for r in module.private_access_policy.private_access_rules :
    "${r.name} (${r.description}) ${r.action}"]
}

```

## Input JSON format

The input file must contain a JSON array, where each item maps to one private access rule.

```json
[
  {
    "action": "BLOCK",
    "active_period": {
      "effective_from": "2026-01-20T03:04:00Z",
      "use_effective_from": true,
      "expires_at": "2027-02-20T03:04:00Z",
      "use_expires_at": true
    },
    "applications": [
      { "name": "private-app-1" }
    ],
    "connection_origins": ["REMOTE", "SITE"],
    "countries": [
      { "name": "United States" }
    ],
    "description": "rule1 description",
    "devices": [
      { "name": "Test device posture 1" }
    ],
    "enabled": true,
    "name": "rule1",
    "platforms": ["LINUX", "WINDOWS"],
    "schedule": {
      "active_on": "WORKING_HOURS",
      "custom_timeframe": {
        "from": "2026-02-20T01:02:00Z",
        "to": "2026-02-20T03:04:00Z"
      },
      "custom_recurring": {
        "days": ["MONDAY", "FRIDAY"],
        "from": "08:04:00",
        "to": "19:30:00"
      }
    },
    "source": {
      "user": [
        { "name": "user_1" },
        { "name": "user_2" }
      ],
      "user_groups": [
        { "name": "group_1" }
      ]
    },
    "tracking": {
      "event": {
        "enabled": true
      },
      "alert": {
        "enabled": true,
        "frequency": "DAILY",
        "subscription_group": [
          { "name": "subscription_group_1" }
        ],
        "webhook": [
          { "name": "webhook_1" }
        ],
        "mailing_list": [
          { "name": "mailing_list_1" }
        ]
      }
    },
    "user_attributes": {
      "risk_score": {
        "category": "LOW",
        "operator": "LTE"
      }
    }
  }
]
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.13 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_cato"></a> [cato](#provider\_cato) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [cato_private_access_policy.this](https://registry.terraform.io/providers/catonetworks/cato/latest/docs/resources/private_access_policy) | resource |
| [cato_private_access_rule.all](https://registry.terraform.io/providers/catonetworks/cato/latest/docs/resources/private_access_rule) | resource |
| [cato_private_access_rule_bulk.this](https://registry.terraform.io/providers/catonetworks/cato/latest/docs/resources/private_access_rule_bulk) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_policy_enabled"></a> [policy\_enabled](#input\_policy\_enabled) | Whether the private access policy is enabled | `bool` | `true` | no |
| <a name="input_private_access_rules_json_file"></a> [private\_access\_rules\_json\_file](#input\_private\_access\_rules\_json\_file) | Path to a JSON file containing an array of private access rule definitions | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_private_access_policy_enabled"></a> [private\_access\_policy\_enabled](#output\_private\_access\_policy\_enabled) | Whether the private access policy is enabled |
| <a name="output_private_access_rules"></a> [private\_access\_rules](#output\_private\_access\_rules) | private access rules sorted by index |
