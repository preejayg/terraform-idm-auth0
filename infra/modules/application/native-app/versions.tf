terraform {
  required_version = ">= 1.7.0"

  required_providers {
    auth0 = {
      source  = "auth0/auth0"
      version = ">= 1.3.0" # Refer to docs for latest version
    }
  }
}
