
resource "auth0_connection" "idm_user_database" {
  name                 = "${var.idm_tenant_id}-domain-user-db"
  strategy             = "auth0"
  is_domain_connection = true


  options {
    import_mode                    = false
    requires_username              = false
    disable_signup                 = true
    enabled_database_customization = true
    custom_scripts = {
      get_user        = file("${path.root}/scripts/${var.idm_userdb_custom_get_user_script}")
      login           = file("${path.root}/scripts/${var.idm_userdb_custom_login_script}")
      change_password = file("${path.root}/scripts/${var.idm_userdb_custom_change_password_script}")

    }
    configuration = {
      CUSTOM_IDP_CLIENT_ORGURL   = var.idm_userdb_custom_idp_url
      CUSTOM_IDP_CLIENT_CLIENTID = var.idm_userdb_custom_idp_clientid
      CUSTOM_IDP_CLIENT_SECRET   = var.idm_userdb_custom_idp_clientsecret
    }
    brute_force_protection = true
    password_policy        = "good"
    password_complexity_options {
      min_length = 8
    }
    password_history {
      enable = true
      size   = 3
    }
    password_no_personal_info {
      enable = true
    }
    password_dictionary {
      enable     = true
      dictionary = ["password", "admin", "1234"]
    }

    mfa {
      active                 = var.idm_userdb_enable_MFA
      return_enroll_settings = true
    }
  }
}
