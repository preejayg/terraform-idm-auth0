provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}


resource "auth0_tenant" "idm_tenant" {
  depends_on        = [module.idm_user_database]
  default_directory = module.idm_user_database.idm_userdb_name

  friendly_name = var.idm_tenant_name
  picture_url   = ""
  support_email = ""
  support_url   = var.idm_tenant_support_url

  allowed_logout_urls     = []
  default_redirection_uri = ""

  session_lifetime      = 168
  idle_session_lifetime = 72
  session_cookie {
    mode = "non-persistent"
  }
  sessions {
    oidc_logout_prompt_enabled = false
  }

  sandbox_version = "18"
  enabled_locales = ["en"]

  flags {
    allow_legacy_delegation_grant_types    = "false"
    allow_legacy_ro_grant_types            = "false"
    allow_legacy_tokeninfo_endpoint        = "false"
    dashboard_insights_view                = "false"
    dashboard_log_streams_next             = "false"
    disable_clickjack_protection_headers   = "false"
    disable_fields_map_fix                 = "false"
    disable_management_api_sms_obfuscation = "false"
    enable_adfs_waad_email_verification    = "false"
    enable_apis_section                    = "false"
    enable_client_connections              = "false"
    enable_custom_domain_in_emails         = "false"
    enable_dynamic_client_registration     = "false"
    #enable_idtoken_api2                    = "false"
    enable_legacy_logs_search_v2           = "false"
    enable_legacy_profile                  = "false"
    enable_pipeline2                       = "false"
    enable_public_signup_user_exists_error = "false"
    no_disclose_enterprise_connections     = "false"
    revoke_refresh_token_grant             = "false"
    use_scope_descriptions_for_consent     = "false"
  }
}

module "idm_user_database" {
  source                             = "./userdb"
  idm_userdb_enable_MFA              = false
  idm_tenant_id                      = var.idm_tenant_id
  idm_userdb_custom_idp_url          = var.idm_tenant_customdb_idp_url
  idm_userdb_custom_idp_clientid     = var.idm_tenant_customdb_idp_clientid
  idm_userdb_custom_idp_clientsecret = var.idm_tenant_customdb_idp_clientsecret

}

# Commented out for now, - remove commenting later when there is proper custom domain
resource "auth0_custom_domain" "b2b_tenant_custom_domain" {
  domain = var.idm_tenant_custom_domain
  type   = "auth0_managed_certs"
}


module "idm_tenant_branding" {
  source              = "./branding"
  idm_tenant_logo_url = var.idm_tenant_logo_url
}


module "idm_tenant_action" {
  source                    = "./action"
  idm_tenant_action_name    = "post-login-security-policies"
  idm_tenant_action_script  = "post-login-security-policies.jsx"
  idm_tenant_action_trigger = "post-login:v3"
}

