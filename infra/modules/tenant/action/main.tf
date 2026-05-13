resource "auth0_action" "idm_tenant_action" {
  #name    = format("${var.idm_tenant_action_name} - %s", timestamp())
  name    = format("${var.idm_tenant_action_name}")
  runtime = "node18"
  deploy  = true
  code    = file("${path.root}/scripts/${var.idm_tenant_action_script}")


  supported_triggers {
    id      = split(":", var.idm_tenant_action_trigger)[0]
    version = split(":", var.idm_tenant_action_trigger)[1]

    //id      = "post-login"
    //version = "v3"
  }


  # Dependencies are future use, not used for now
  /*
  dynamic "dependencies" {
    for_each = var.idm_tenant_action_dependencies

    content {
      name    = each.value
      version = "latest"
    }
  }
  */

  #Secrets are for future use, not used for now
  /*
  dynamic "secrets" {
    for_each = var.idm_tenant_action_secrets

    content {
      name  = each.key
      value = each.value
    }

  }
  */

}

