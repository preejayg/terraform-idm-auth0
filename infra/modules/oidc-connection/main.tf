provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}

resource "auth0_connection" "idm_oidc_connection" {
  name           = var.idm_oidc_conn_name
  display_name   = var.idm_oidc_conn_display_name
  strategy       = "oidc"
  show_as_button = false

  options {
    client_id                = var.idm_m2m_client_id
    client_secret            = var.idm_m2m_client_secret
    domain_aliases           = var.idm_oidc_conn_domain_alias
    tenant_domain            = var.idm_oidc_conn_tenant_domain
    icon_url                 = var.idm_oidc_conn_icon_url
    type                     = "back_channel"
    issuer                   = var.idm_oidc_issuer
    jwks_uri                 = var.idm_oidc_jwks_uri
    discovery_url            = var.idm_oidc_conn_discovery_url
    token_endpoint           = var.idm_oidc_token_endpoint
    userinfo_endpoint        = var.idm_oidc_userinfo_endpoint
    authorization_endpoint   = var.idm_oidc_authorization_endpoint
    scopes                   = ["openid", "email", "profile"]
    set_user_root_attributes = "on_first_login"
    # Not used currently. We can uncomment if needed in future
    #non_persistent_attrs     = ["ethnicity", "gender"]

    connection_settings {
      pkce = "auto"
    }

    attribute_map {
      mapping_mode   = "use_map"
      userinfo_scope = "openid email profile groups"
      attributes = jsonencode({
        "name" : "$${context.tokenset.name}",
        "email" : "$${context.tokenset.email}",
        "email_verified" : "$${context.tokenset.email_verified}",
        "nickname" : "$${context.tokenset.nickname}",
        "picture" : "$${context.tokenset.picture}",
        "given_name" : "$${context.tokenset.given_name}",
        "family_name" : "$${context.tokenset.family_name}"
      })
    }
  }
}
