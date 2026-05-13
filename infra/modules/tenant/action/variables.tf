variable "idm_tenant_action_name" {
  description = "Name of the action"
  type        = string
}

variable "idm_tenant_action_trigger" {
  description = "Action Trigger type of format <action>:<version> e.g. post-login:v3"
  type        = string
}

variable "idm_tenant_action_script" {
  description = "Name of the file comtaining the script"
  type        = string
  default     = "post-login-security-policies.jsx"
}


variable "idm_tenant_action_dependencies" {
  description = "Set of dependencies for action"
  type        = set(string)
  default     = []
}

variable "idm_tenant_action_secrets" {
  description = "Set of secrets for action"
  type        = map(string)
  default     = {}
}
