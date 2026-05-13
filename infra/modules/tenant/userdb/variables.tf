variable "idm_tenant_id" {
  description = "tenant Id to which User password database will be associated to"
  type        = string
}

variable "idm_userdb_custom_get_user_script" {
  description = "File name of the get user script for Custom DB"
  type        = string
  default     = "customdb-getuser.jsx"
}

variable "idm_userdb_custom_login_script" {
  description = "File name of the login script for Custom DB"
  type        = string
  default     = "customdb-login.jsx"
}

variable "idm_userdb_custom_change_password_script" {
  description = "File name of the change password script for Custom DB"
  type        = string
  default     = "customdb-changepwd.jsx"
}

variable "idm_userdb_enable_MFA" {
  description = "Indicate whether to enable MFA for User Database"
  type        = bool
  default     = false
}

variable "idm_userdb_custom_idp_url" {
  description = "Custom IDP URL"
  type        = string
  default     = ""
}

variable "idm_userdb_custom_idp_clientid" {
  description = "Custom IDP client ID"
  type        = string
  default     = ""
}

variable "idm_userdb_custom_idp_clientsecret" {
  description = "Custom IDP client Secret"
  type        = string
  default     = ""
}
