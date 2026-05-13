# ========================================
# Example Configuration for Auth0 Tenant Setup
# ========================================
# This file demonstrates how to configure Auth0 resources
# Copy this file and customize for your company
# ========================================

env = "development"

# ========================================
# Tenant Configuration
# ========================================
tenant = {
  tenant_id               = "your-tenant-id"
  tenant_domain           = "your-company.auth0.com"
  custom_domain           = "auth.yourcompany.com"
  terraform_client_id     = "YOUR_TERRAFORM_M2M_CLIENT_ID"     # Store in secrets
  terraform_client_secret = "YOUR_TERRAFORM_M2M_CLIENT_SECRET" # Store in secrets
  tenant_name             = "Your Company Identity Management"
  logo_url                = "https://yourcompany.com/logo.png"
  support_url             = "https://yourcompany.com/support"
  enable_mfa              = false

  # Optional: Custom Database IDP configuration (if using external IDP)
  customdb_idp_url           = ""
  customdb_idp_client_id     = ""
  customdb_idp_client_secret = ""
}

# ========================================
# Organisations Configuration
# ========================================
# Define multiple organisations (business units, customers, partners, etc.)
organisations = {
  # Example: Division A
  "division-a" = {
    name            = "division-a"
    display_name    = "Division A"
    logo_url        = "https://yourcompany.com/assets/division-a-logo.png"
    primary_color   = "#0066CC"
    page_background = "#F5F5F5"
  }

  # Example: Division B
  "division-b" = {
    name            = "division-b"
    display_name    = "Division B"
    logo_url        = "https://yourcompany.com/assets/division-b-logo.png"
    primary_color   = "#00AA66"
    page_background = "#FFFFFF"
  }

  # Example: Partner Organization
  "partner-acme" = {
    name            = "partner-acme"
    display_name    = "ACME Corporation"
    logo_url        = "https://acme.com/logo.png"
    primary_color   = "#FF6600"
    page_background = "#FAFAFA"
  }
}

# ========================================
# Web Applications Configuration
# ========================================
web_applications = {
  # Example: Main business portal
  "business-portal" = {
    name                         = "Business Portal"
    description                  = "Main business application portal"
    org_usage                    = "require" # "none", "allow", or "require"
    app_url                      = "https://portal.yourcompany.com"
    initiate_login_uri           = "" # Will default to {app_url}/login
    callbacks                    = ["https://portal.yourcompany.com/callback"]
    allowed_origins              = ["https://portal.yourcompany.com"]
    allowed_logout_urls          = ["https://portal.yourcompany.com"]
    web_origins                  = ["https://portal.yourcompany.com"]
    oidc_backchannel_logout_urls = ["https://portal.yourcompany.com/logout"]
    enable_default_connection    = true
  }

  # Example: Admin dashboard
  "admin-dashboard" = {
    name                         = "Admin Dashboard"
    description                  = "Internal admin dashboard"
    org_usage                    = "none"
    app_url                      = "https://admin.yourcompany.com"
    initiate_login_uri           = ""
    callbacks                    = ["https://admin.yourcompany.com/callback"]
    allowed_origins              = ["https://admin.yourcompany.com"]
    allowed_logout_urls          = ["https://admin.yourcompany.com"]
    web_origins                  = ["https://admin.yourcompany.com"]
    oidc_backchannel_logout_urls = []
    enable_default_connection    = true
  }
}

# ========================================
# Native/Mobile Applications Configuration
# ========================================
native_applications = {
  # Example: Mobile app
  "mobile-app" = {
    name                         = "Your Company Mobile App"
    description                  = "iOS and Android mobile application"
    org_usage                    = "allow"
    initiate_login_uri           = "" # Optional
    callbacks                    = ["yourcompany://callback"]
    allowed_logout_urls          = ["yourcompany://logout"]
    oidc_backchannel_logout_urls = [] # Optional
    enable_default_connection    = true
  }
}

# ========================================
# Machine-to-Machine Applications Configuration
# ========================================
m2m_applications = {
  # Example: Backend service
  "backend-service" = {
    name        = "Backend Service"
    description = "Backend API service for internal use"
    # Optional: Grant scopes to specific API
    # scopes = {
    #   resource_server_identifier = "https://api.yourcompany.com"
    #   scopes                     = ["read:data", "write:data"]
    # }
  }

  # Example: Data sync service with scopes
  "data-sync" = {
    name        = "Data Synchronization Service"
    description = "Service for syncing data between systems"
    scopes = {
      resource_server_identifier = "https://api.yourcompany.com"
      scopes                     = ["read:data", "write:data"]
    }
  }
}

# ========================================
# Resource Servers (APIs) Configuration
# ========================================
resource_servers = {
  # Example: Main API
  "main-api" = {
    name       = "Main API"
    identifier = "https://api.yourcompany.com"
    scopes = [
      {
        name        = "read:data"
        description = "Read access to data"
      },
      {
        name        = "write:data"
        description = "Write access to data"
      },
      {
        name        = "delete:data"
        description = "Delete data"
      }
    ]
  }

  # Example: Admin API
  "admin-api" = {
    name       = "Admin API"
    identifier = "https://api.yourcompany.com/admin"
    scopes = [
      {
        name        = "read:users"
        description = "Read user information"
      },
      {
        name        = "write:users"
        description = "Modify user information"
      },
      {
        name        = "manage:roles"
        description = "Manage user roles"
      }
    ]
  }
}

# ========================================
# OIDC Connections Configuration (Optional)
# ========================================
# Use this for enterprise OIDC federation
oidc_connections = {
  # Example: Partner OIDC connection
  # "partner-idp" = {
  #   name                    = "partner-idp"
  #   display_name            = "Partner Identity Provider"
  #   client_id               = "partner-client-id"
  #   client_secret           = "partner-client-secret" # Store in secrets
  #   domain_aliases          = ["partner.com"]
  #   icon_url                = "https://partner.com/icon.svg"
  #   tenant_domain           = "https://partner.auth0.com"
  #   issuer                  = "https://partner.auth0.com"
  #   jwks_uri                = "https://partner.auth0.com/.well-known/jwks.json"
  #   token_endpoint          = "https://partner.auth0.com/oauth/token"
  #   userinfo_endpoint       = "https://partner.auth0.com/userinfo"
  #   authorization_endpoint  = "https://partner.auth0.com/authorize"
  #   discovery_url           = "https://partner.auth0.com/.well-known/openid-configuration"
  # }
}
