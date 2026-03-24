variable "policy_enabled" {
  description = "Whether the private access policy is enabled"
  type        = bool
  default     = true
}

variable "private_access_rules_json_file" {
  description = "Path to a JSON file containing an array of private access rule definitions"
  type        = string

  validation {
    condition     = fileexists(var.private_access_rules_json_file)
    error_message = "The private_access_rules_json_file path must point to an existing file."
  }

  validation {
    condition     = can(jsondecode(file(var.private_access_rules_json_file)))
    error_message = "The private_access_rules_json_file content must be valid JSON."
  }

  validation {
    condition     = can([for rule in jsondecode(file(var.private_access_rules_json_file)) : rule.name])
    error_message = "The private_access_rules_json_file content must be a JSON array of objects that include a 'name' field."
  }

  validation {
    condition     = length(distinct([for rule in jsondecode(file(var.private_access_rules_json_file)) : rule.name])) == length([for rule in jsondecode(file(var.private_access_rules_json_file)) : rule.name])
    error_message = "Each private access rule in private_access_rules_json_file must have a unique 'name'."
  }
}
