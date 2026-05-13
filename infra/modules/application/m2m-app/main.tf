
provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}

resource "auth0_client" "idm_m2m_app" {
  name                                = var.idm_app_name
  description                         = var.idm_app_desc
  app_type                            = "non_interactive"
  custom_login_page_on                = false
  is_first_party                      = true
  is_token_endpoint_ip_header_trusted = false

  #initiate_login_uri  = var.idm_app_initiate_login_uri
  #callbacks = var.idm_app_callbacks
  #allowed_origins     = var.idm_app_allowed_origins
  #allowed_logout_urls = var.idm_app_allowed_logout_urls
  #web_origins         = var.idm_app_web_origins
  cross_origin_auth = false
  oidc_conformant   = true
  #oidc_backchannel_logout_urls          = var.idm_app_oidc_backchannel_logout_urls
  require_pushed_authorization_requests = false
  grant_types = [
    "client_credentials",
    "refresh_token"
  ]

  # Uncomment if needs to be used  
  //client_metadata = {
  //  foo = "zoo"
  //}

  jwt_configuration {
    lifetime_in_seconds = 3600
    secret_encoded      = true
    alg                 = "RS256"
  }

  refresh_token {
    expiration_type     = "expiring"
    rotation_type       = "rotating"
    idle_token_lifetime = "1296000"
    leeway              = 0
    token_lifetime      = 2592000


  }

  sso          = false
  sso_disabled = false

}


# Configuring client_secret_post as an authentication method.
resource "auth0_client_credentials" "idm_oidc_client_creds" {
  client_id             = auth0_client.idm_m2m_app.id
  authentication_method = "client_secret_post"
}

# Grant access to Resource server for particular scopes
resource "auth0_client_grant" "idm_m2m_app_api_grant" {
  client_id = auth0_client.idm_m2m_app.id
  audience  = var.idm_app_scopes.resource_server_identifier
  scopes    = var.idm_app_scopes.scopes
}
