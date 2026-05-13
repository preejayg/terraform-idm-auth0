resource "auth0_branding" "idm_tenant_branding" {
  logo_url    = var.idm_tenant_logo_url
  favicon_url = var.idm_tenant_fevicon_url

  # Not customising the login, as custom login impacts ability to use passwordless login in the future ? 
  #universal_login {
  #  body = file("${path.module}/login.htm")
  #}

  colors {
    page_background = "#000000"
    primary         = "#635dff"
  }

}

# We probably wont customise, but if required it can be uncommented
/*
resource "auth0_branding_theme" "b2b_idm_branding_theme" {
  display_name = "b2b_idm_branding_theme"
  borders {}
  colors {}
  fonts {
    body_text {}
    buttons_text {}
    font_url = ""
    input_labels {}
    links {}
    links_style = ""
    reference_text_size = ""
    subtitle {}
    title {}
  }
  page_background {}
  widget {}
}
*/

resource "auth0_email_provider" "sendgrid_email_provider" {
  name                 = "sendgrid"
  enabled              = true
  default_from_address = "donotreply@cesystems.com"

  # Read it from Vault (to be changed)
  credentials {
    api_key = "var.sendgrid_api_key"
  }
}

resource "auth0_email_template" "idm_verify_email_tempplate" {
  depends_on = [auth0_email_provider.sendgrid_email_provider]

  template                = "verify_email"
  subject                 = "Confirm your account"
  body                    = file("${path.root}/templates/email-templates/ces-verify-email-v1.htm")
  from                    = "donotreply@cesystems.com"
  syntax                  = "liquid"
  url_lifetime_in_seconds = 3600
  enabled                 = true
}

