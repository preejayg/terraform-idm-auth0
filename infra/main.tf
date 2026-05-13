# ========================================
# Generic Auth0 Tenant Configuration
# ========================================
# This file provides a generic, data-driven approach to configure Auth0
# All configurations are driven by variables defined in tfvars files
# ========================================

# ========================================
# Tenant Configuration
# ========================================
module "auth0_tenant" {
  source = "./modules/tenant"

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_tenant_name                      = var.tenant.tenant_name
  idm_tenant_id                        = var.tenant.tenant_id
  idm_tenant_custom_domain             = var.tenant.custom_domain
  idm_tenant_logo_url                  = var.tenant.logo_url
  idm_tenant_support_url               = var.tenant.support_url
  idm_tenant_enable_MFA                = var.tenant.enable_mfa
  idm_tenant_customdb_idp_url          = var.tenant.customdb_idp_url
  idm_tenant_customdb_idp_clientid     = var.tenant.customdb_idp_client_id
  idm_tenant_customdb_idp_clientsecret = var.tenant.customdb_idp_client_secret
}

# ========================================
# Organisations Configuration
# ========================================
module "organisations" {
  source   = "./modules/organisation"
  for_each = var.organisations

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_org_name            = each.value.name
  idm_org_display_name    = each.value.display_name
  idm_org_logo_url        = each.value.logo_url
  idm_org_primary_color   = each.value.primary_color
  idm_org_page_background = each.value.page_background
  idm_org_connections     = [module.auth0_tenant.idm_tenant_default_userdb_id]
}

# ========================================
# Web Applications Configuration
# ========================================
module "web_applications" {
  source   = "./modules/application/web-app"
  for_each = var.web_applications

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_app_name                         = each.value.name
  idm_app_desc                         = each.value.description
  idm_app_org_enabled                  = each.value.org_usage
  idm_app_initiate_login_uri           = each.value.initiate_login_uri != "" ? each.value.initiate_login_uri : "${each.value.app_url}/login"
  idm_app_callbacks                    = each.value.callbacks
  idm_app_allowed_origins              = each.value.allowed_origins
  idm_app_allowed_logout_urls          = each.value.allowed_logout_urls
  idm_app_web_origins                  = each.value.web_origins
  idm_app_oidc_backchannel_logout_urls = each.value.oidc_backchannel_logout_urls
  idm_app_connections                  = each.value.enable_default_connection ? [module.auth0_tenant.idm_tenant_default_userdb_id] : []
}

# ========================================
# Native/Mobile Applications Configuration
# ========================================
module "native_applications" {
  source   = "./modules/application/native-app"
  for_each = var.native_applications

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_app_name                         = each.value.name
  idm_app_desc                         = each.value.description
  idm_app_org_enabled                  = each.value.org_usage
  idm_app_initiate_login_uri           = lookup(each.value, "initiate_login_uri", "")
  idm_app_callbacks                    = each.value.callbacks
  idm_app_allowed_logout_urls          = each.value.allowed_logout_urls
  idm_app_oidc_backchannel_logout_urls = lookup(each.value, "oidc_backchannel_logout_urls", [])
  idm_app_connections                  = each.value.enable_default_connection ? [module.auth0_tenant.idm_tenant_default_userdb_id] : []
}

# ========================================
# Machine-to-Machine Applications Configuration
# ========================================
module "m2m_applications" {
  source   = "./modules/application/m2m-app"
  for_each = var.m2m_applications

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_app_name   = each.value.name
  idm_app_desc   = each.value.description
  idm_app_scopes = lookup(each.value, "scopes", { resource_server_identifier = "", scopes = [] })
}

# ========================================
# Resource Servers (APIs) Configuration
# ========================================
module "resource_servers" {
  source   = "./modules/resource-server"
  for_each = var.resource_servers

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_resource_server_name       = each.value.name
  idm_resource_server_identifier = each.value.identifier
  idm_resource_server_scopes     = each.value.scopes
}

# ========================================
# OIDC Connections Configuration
# ========================================
module "oidc_connections" {
  source   = "./modules/oidc-connection"
  for_each = var.oidc_connections

  idm_domain            = var.tenant.tenant_domain
  idm_m2m_client_id     = var.tenant.terraform_client_id
  idm_m2m_client_secret = var.tenant.terraform_client_secret

  idm_oidc_conn_name              = each.value.name
  idm_oidc_conn_display_name      = each.value.display_name
  idm_oidc_conn_client_id         = each.value.client_id
  idm_oidc_conn_client_secret     = each.value.client_secret
  idm_oidc_conn_domain_alias      = each.value.domain_aliases
  idm_oidc_conn_icon_url          = each.value.icon_url
  idm_oidc_conn_tenant_domain     = each.value.tenant_domain
  idm_oidc_issuer                 = each.value.issuer
  idm_oidc_jwks_uri               = each.value.jwks_uri
  idm_oidc_token_endpoint         = each.value.token_endpoint
  idm_oidc_userinfo_endpoint      = each.value.userinfo_endpoint
  idm_oidc_authorization_endpoint = each.value.authorization_endpoint
  idm_oidc_conn_discovery_url     = each.value.discovery_url
}
