
provider "auth0" {
  domain        = var.idm_domain
  client_id     = var.idm_m2m_client_id
  client_secret = var.idm_m2m_client_secret
}

resource "auth0_resource_server" "idm_resource_server" {
  name       = var.idm_resource_server_name
  identifier = var.idm_resource_server_identifier

}

resource "auth0_resource_server_scopes" "idm_resource_server_scopes" {
  resource_server_identifier = auth0_resource_server.idm_resource_server.identifier


  dynamic "scopes" {
    for_each = var.idm_resource_server_scopes

    content {
      name        = scopes.value.name
      description = scopes.value.description
    }
  }
}
