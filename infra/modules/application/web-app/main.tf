provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}

resource "auth0_client" "idm_web_app" {
  name                                = var.idm_app_name
  description                         = var.idm_app_desc
  app_type                            = "regular_web"
  organization_usage                  = var.idm_app_org_enabled
  custom_login_page_on                = false
  is_first_party                      = true
  is_token_endpoint_ip_header_trusted = false

  initiate_login_uri  = var.idm_app_initiate_login_uri
  callbacks           = var.idm_app_callbacks
  allowed_origins     = var.idm_app_allowed_origins
  allowed_logout_urls = var.idm_app_allowed_logout_urls
  web_origins         = var.idm_app_web_origins
  cross_origin_auth   = false

  oidc_conformant                       = true
  oidc_backchannel_logout_urls          = var.idm_app_oidc_backchannel_logout_urls
  require_pushed_authorization_requests = false
  grant_types = [
    "authorization_code",
    //"http://auth0.com/oauth/grant-type/password-realm",  //Not supported with Organisation
    //"implicit",
    //"password",                                         //Not supported with Organisation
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

  #Currently not used, but in future if needed it can be enabled
  /*
  addons {
    samlp {
      audience = "https://example.com/saml"
      issuer   = "https://example.com"
      mappings = {
        email = "http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress"
        name  = "http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name"
      }
      create_upn_claim                   = false
      passthrough_claims_with_no_mapping = false
      map_unknown_claims_as_is           = false
      map_identities                     = false
      name_identifier_format             = "urn:oasis:names:tc:SAML:2.0:nameid-format:persistent"
      name_identifier_probes = [
        "http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress"
      ]
      #signing_cert = "-----BEGIN PUBLIC KEY-----\nMIGf...bpP/t3\n+JGNGIRMj1hF1rnb6QIDAQAB\n-----END PUBLIC KEY-----\n"
      signing_cert = file("file("${path.module}/${var.b2b_idm_app_name}_cert.pub")
    }
  }
  */

}


# Configuring client_secret_post as an authentication method.
resource "auth0_client_credentials" "idm_oidc_client_creds" {
  client_id             = auth0_client.idm_web_app.id
  authentication_method = "client_secret_post"
}

#Attach list of connections to Web app
resource "auth0_connection_client" "my_conn_client_assoc" {
  client_id = auth0_client.idm_web_app.id

  count = length(var.idm_app_connections)
  //for_each      = tolist(var.idm_app_connections)
  //connection_id = each.value
  connection_id = var.idm_app_connections[count.index]

}


