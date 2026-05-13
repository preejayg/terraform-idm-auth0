provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}



resource "auth0_organization" "idm_organization" {
  name         = var.idm_org_name
  display_name = var.idm_org_display_name

  branding {
    logo_url = var.idm_org_logo_url
    colors = {
      primary         = var.idm_org_primary_color
      page_background = var.idm_org_page_background
    }
  }
}


resource "auth0_organization_connections" "idm_org_connections" {
  organization_id = auth0_organization.idm_organization.id

  count = length(var.idm_org_connections)
  //for_each = toset(var.idm_org_connections)

  enabled_connections {
    //connection_id              = each.value
    connection_id              = var.idm_org_connections[count.index]
    assign_membership_on_login = true
    is_signup_enabled          = false
    show_as_button             = true
  }

}


