provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}

resource "auth0_client" "idm_native_app" {
  name                                = var.idm_app_name
  description                         = var.idm_app_desc
  app_type                            = "native"
  organization_usage                  = var.idm_app_org_enabled
  custom_login_page_on                = false
  is_first_party                      = true
  is_token_endpoint_ip_header_trusted = false

  #initiate_login_uri  = var.idm_app_initiate_login_uri
  callbacks = var.idm_app_callbacks
  #allowed_origins     = var.idm_app_allowed_origins
  allowed_logout_urls = var.idm_app_allowed_logout_urls
  #web_origins         = var.idm_app_web_origins
  cross_origin_auth                     = false
  oidc_conformant                       = true
  oidc_backchannel_logout_urls          = var.idm_app_oidc_backchannel_logout_urls
  require_pushed_authorization_requests = false
  grant_types = [
    "authorization_code",
    //"http://auth0.com/oauth/grant-type/password-realm",
    //"implicit",
    //"password",
    "refresh_token"
  ]

  # Uncomment if needs to be used  
  //client_metadata = {
  //  foo = "zoo"
  //}

  mobile {
    dynamic "ios" {
      for_each = var.idm_app_ios_team_id != null ? [0] : []

      content {
        team_id               = var.idm_app_ios_team_id
        app_bundle_identifier = var.idm_app_ios_bundle_identifier
      }
    }

    dynamic "android" {
      for_each = var.idm_app_android_cert_fingerprints != null ? [0] : []

      content {
        app_package_name         = var.idm_app_android_package_name
        sha256_cert_fingerprints = var.idm_app_android_cert_fingerprints
      }
    }
  }

  native_social_login {
    apple {
      enabled = "false"
    }

    facebook {
      enabled = "false"
    }
  }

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
  client_id             = auth0_client.idm_native_app.id
  authentication_method = "none"
}

#Attach list of connections to Web app
resource "auth0_connection_client" "my_conn_client_assoc" {
  client_id = auth0_client.idm_native_app.id

  count = length(var.idm_app_connections)
  //for_each      = toset(var.idm_app_connections)
  //connection_id = each.value
  connection_id = each.value[count.index]
}
