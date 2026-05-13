# ========================================
# Outputs - Auth0 Resources
# ========================================

# ========================================
# Tenant Outputs
# ========================================
output "tenant_default_userdb_id" {
  description = "The default user database connection ID"
  value       = module.auth0_tenant.idm_tenant_default_userdb_id
}

# ========================================
# Organisation Outputs
# ========================================
output "organisation_ids" {
  description = "Map of organisation names to their IDs"
  value = {
    for key, org in module.organisations : key => org.idm_org_id
  }
}

# ========================================
# Web Application Outputs
# ========================================
output "web_application_client_ids" {
  description = "Map of web application names to their client IDs"
  value = {
    for key, app in module.web_applications : key => app.idm_app_client_id
  }
  sensitive = true
}

# ========================================
# Native Application Outputs
# ========================================
output "native_application_client_ids" {
  description = "Map of native application names to their client IDs"
  value = {
    for key, app in module.native_applications : key => app.idm_app_client_id
  }
  sensitive = true
}

# ========================================
# M2M Application Outputs
# ========================================
output "m2m_application_client_ids" {
  description = "Map of M2M application names to their client IDs"
  value = {
    for key, app in module.m2m_applications : key => app.idm_app_client_id
  }
  sensitive = true
}

# ========================================
# Resource Server Outputs
# ========================================
output "resource_server_identifiers" {
  description = "Map of resource server names to their identifiers"
  value = {
    for key, rs in module.resource_servers : key => rs.idm_resource_server_identifier
  }
}

# ========================================
# OIDC Connection Outputs
# ========================================
output "oidc_connection_ids" {
  description = "Map of OIDC connection names to their IDs"
  value = {
    for key, conn in module.oidc_connections : key => conn.idm_oidc_conn_id
  }
}
