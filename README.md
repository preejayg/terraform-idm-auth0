# Auth0 Identity and Access Management - Terraform

> **A generic, reusable Terraform configuration for provisioning and managing Auth0 tenancy**

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.3.0-623CE4?logo=terraform)](https://www.terraform.io/)
[![Auth0](https://img.shields.io/badge/Auth0-Supported-EB5424?logo=auth0)](https://auth0.com/)

## 🎯 Overview

This repository provides a **company-agnostic, data-driven Terraform framework** for setting up and managing Auth0 resources. Instead of hardcoding configurations, all resources are defined through variables in `.tfvars` files, making it reusable across any company or environment.

### What's Included

**Reusable Modules:**

- **Tenant** - Configure Auth0 tenant with branding, MFA, custom domains, and security settings
- **Organisations** - Provision B2B organisations for multi-tenant scenarios
- **Applications** - Create and configure various types of applications:
  - Web Applications (SPAs, traditional web apps)
  - Native Applications (iOS, Android mobile apps)
  - Machine-to-Machine Applications (backend services, APIs)
- **Resource Servers** - Configure API resource servers with scopes and permissions
- **OIDC Connections** - Set up enterprise identity federation via OIDC

**Infrastructure Code:**

- Generic, data-driven `main.tf` using Terraform `for_each` loops
- Comprehensive variable definitions for all resource types
- Example configurations for different use cases
- Output definitions for automation and integration

## 🚀 Quick Start

### Prerequisites

1. **Auth0 Tenant** - Create via [Auth0 Dashboard](https://manage.auth0.com/)
2. **M2M Application** - Create a Machine-to-Machine app in Auth0 for Terraform with full management API scopes
3. **Terraform** - Version >= 1.3.0 ([Download](https://www.terraform.io/downloads))
4. **Auth0 Credentials:**
   - Tenant Domain (e.g., `yourcompany.auth0.com`)
   - Terraform M2M Client ID
   - Terraform M2M Client Secret
   - Tenant ID

### Get Started in 5 Minutes

```bash
# 1. Copy example configuration
cp infra/config/example.tfvars infra/config/production.tfvars

# 2. Edit with your Auth0 details
vim infra/config/production.tfvars

# 3. Initialize Terraform
cd infra
terraform init

# 4. Preview changes
terraform plan -var-file="config/production.tfvars"

# 5. Apply configuration
terraform apply -var-file="config/production.tfvars"
```

📖 **Detailed Guide:** See [QUICKSTART.md](./QUICKSTART.md) for a complete walkthrough

## ⚙️ Backend Configuration

Terraform stores infrastructure state in a **backend**. For **GitHub Actions deployments**, you need a remote backend that runners can access.

### Recommended: Terraform Cloud (Free)

**Best for GitHub Actions** - No infrastructure needed, free tier, perfect integration.

```bash
# 1. Create account at app.terraform.io
# 2. Create organization and workspaces (one per environment)
# 3. Add TF_API_TOKEN to GitHub Secrets

# 4. Copy backend template
cd infra
cp backend.cloud.example backend.tf.dev
cp backend.cloud.example backend.tf.stg
cp backend.cloud.example backend.tf.prod

# 5. Edit each file with your organization name
vim backend.tf.dev  # Change organization and workspace name
```

### Local Testing

**For local development only** - not for GitHub Actions:

```bash
cd infra
terraform init
terraform plan -var-file="config/development.tfvars"
terraform apply -var-file="config/development.tfvars"
```

No backend configuration needed - Terraform uses local state by default.

📖 **Complete backend setup guide:** [infra/BACKEND_SETUP.md](./infra/BACKEND_SETUP.md)

**Note:** Backend files (`backend.tf.*`) are in `.gitignore` - each organization customizes their own. Example templates are provided.

## 📁 Repository Structure

```
terraform-idm-auth0/
├── infra/
│   ├── main.tf                      # Generic resource definitions (for_each loops)
│   ├── variables.tf                 # Variable declarations
│   ├── outputs.tf                   # Output definitions
│   ├── versions.tf                  # Provider version constraints
│   ├── backend.cloud.example        # Terraform Cloud backend (for GitHub Actions)
│   ├── backend.local.example        # Local backend (for local testing)
│   ├── BACKEND_SETUP.md             # Backend configuration guide
│   ├── config/
│   │   ├── example.tfvars           # Template configuration
│   │   ├── ces-migrated.tfvars      # CES migration example
│   │   ├── development.tfvars       # Dev environment
│   │   ├── staging.tfvars           # Staging environment
│   │   └── production.tfvars        # Production environment
│   ├── modules/
│   │   ├── tenant/                  # Tenant configuration module
│   │   ├── organisation/            # Organisation module
│   │   ├── application/
│   │   │   ├── web-app/            # Web application module
│   │   │   ├── native-app/         # Native/mobile app module
│   │   │   └── m2m-app/            # M2M application module
│   │   ├── resource-server/         # API resource server module
│   │   └── oidc-connection/         # OIDC federation module
│   ├── scripts/                     # Auth0 Action scripts
│   └── templates/                   # Email and login templates
├── .github/
│   ├── workflows/
│   │   ├── build.yaml              # CI: Validation, security scan, lint
│   │   └── deploy.yaml             # CD: Multi-environment deployment
│   ├── WORKFLOWS_GUIDE.md          # GitHub Actions workflows guide
│   └── SECRETS_SETUP.md            # GitHub Secrets setup guide
├── QUICKSTART.md                    # Quick start guide
├── MIGRATION_GUIDE.md               # Migration from old structure
└── README.md                        # This file
```

## 🏗️ Architecture

This framework supports a typical Auth0 B2B architecture:

```
Auth0 Tenant
├── Tenant Settings (Branding, MFA, Custom Domain)
├── Organisations (B2B Multi-Tenancy)
│   ├── Organisation A (Division/Partner/Customer)
│   ├── Organisation B
│   └── Organisation C
├── Applications
│   ├── Web Applications (Customer/Admin Portals)
│   ├── Native Applications (Mobile Apps)
│   └── M2M Applications (Backend Services)
├── Resource Servers (APIs)
│   ├── Public API
│   └── Internal API
└── Connections
    ├── Database Connection (Default)
    └── OIDC Connections (Enterprise SSO)
```

## 💡 How to Use

### For New Companies

1. **Copy the template:**

   ```bash
   cp infra/config/example.tfvars infra/config/yourcompany-prod.tfvars
   ```

2. **Configure your tenant, organisations, and applications** in the `.tfvars` file

3. **Deploy:**
   ```bash
   cd infra
   terraform init
   terraform apply -var-file="config/yourcompany-prod.tfvars"
   ```

### For Existing Configurations (Migration)

If you have an existing hardcoded configuration:

1. **Review the migration guide:** [MIGRATION_GUIDE.md](./MIGRATION_GUIDE.md)
2. **Backup current state:** `terraform state pull > backup.tfstate`
3. **Create new tfvars** based on existing configuration
4. **Migrate Terraform state** using `terraform state mv`
5. **Verify and apply**

## 📝 Configuration Examples

### Define Organizations

```hcl
organisations = {
  "division-north" = {
    name            = "division-north"
    display_name    = "North Division"
    logo_url        = "https://cdn.example.com/north-logo.png"
    primary_color   = "#0066CC"
    page_background = "#F5F5F5"
  }

  "partner-acme" = {
    name            = "partner-acme"
    display_name    = "ACME Corporation"
    logo_url        = "https://acme.com/logo.png"
    primary_color   = "#FF6600"
    page_background = "#FFFFFF"
  }
}
```

### Define Applications

```hcl
web_applications = {
  "customer-portal" = {
    name        = "Customer Portal"
    description = "Self-service customer portal"
    org_usage   = "require"
    app_url     = "https://portal.example.com"
    callbacks   = ["https://portal.example.com/callback"]
    # ... more settings
  }
}
```

### Define APIs

```hcl
resource_servers = {
  "main-api" = {
    name       = "Main API"
    identifier = "https://api.example.com"
    scopes = [
      { name = "read:data",  description = "Read access" },
      { name = "write:data", description = "Write access" }
    ]
  }
}
```

📖 **Complete examples:** See [example.tfvars](./infra/config/example.tfvars)

## 🔐 Security & Secrets Management

## 🔐 Security & Secrets Management

**⚠️ NEVER commit secrets to version control**

### Store Secrets in Vault

Store sensitive credentials in Vault at:

```
/<cluster_name>/<env_name>/terraform-idm-b2b-auth0/terraform-idm-b2b-secret
```

### .gitignore Configuration

```gitignore
# Terraform
*.tfstate
*.tfstate.backup
.terraform/
.terraform.lock.hcl
tfplan

# Secrets
*.tfvars.secret
*secret*.tfvars
```

### Use Placeholders in Configs

In your `.tfvars` files:

```hcl
tenant = {
  terraform_client_id     = "TO_BE_INJECTED_FROM_VAULT"
  terraform_client_secret = "TO_BE_INJECTED_FROM_VAULT"
  # ...
}
```

Inject secrets via CI/CD or locally before applying.

## 🔄 CI/CD with GitHub Actions

This repository includes **generic, production-ready GitHub Actions workflows** for automated validation and deployment.

### Workflows Included

#### 1. **Build & Validate** (`.github/workflows/build.yaml`)

Automatically runs on pull requests and commits:

- ✅ Terraform validation
- ✅ Security scanning (Checkov)
- ✅ Linting (TFLint)
- ✅ Creates GitHub releases

#### 2. **Deploy to Auth0** (`.github/workflows/deploy.yaml`)

Manual deployment workflow:

- 📋 Multi-environment support (dev/staging/prod)
- 🔐 Uses GitHub Secrets for credentials
- 🔍 Two-phase deployment (plan → review → apply)
- ✅ Environment protection rules
- 📊 Deployment summaries

### Quick Setup

**Step 1: Configure GitHub Secrets**

Add these secrets in **Settings → Secrets → Actions**:

| Secret Name                     | Description                              |
| ------------------------------- | ---------------------------------------- |
| `AUTH0_TENANT_ID`               | Your Auth0 tenant ID                     |
| `AUTH0_TENANT_DOMAIN`           | Auth0 domain (e.g., `company.auth0.com`) |
| `AUTH0_TERRAFORM_CLIENT_ID`     | M2M app client ID                        |
| `AUTH0_TERRAFORM_CLIENT_SECRET` | M2M app client secret                    |
| `AUTH0_TENANT_NAME`             | Friendly tenant name                     |
| `AUTH0_LOGO_URL`                | Company logo URL                         |
| `AUTH0_SUPPORT_URL`             | Support page URL                         |

📖 **Complete setup guide:** [.github/SECRETS_SETUP.md](.github/SECRETS_SETUP.md)

**Step 2: Run Deployment**

1. Go to **Actions** tab
2. Select **Deploy to Auth0**
3. Choose environment (`development`, `staging`, `production`)
4. Review Terraform plan
5. Approve and deploy

### Multi-Environment Setup

Use **GitHub Environments** for different Auth0 tenants:

```
development → dev.auth0.com tenant
staging     → staging.auth0.com tenant
production  → company.auth0.com tenant
```

Add environment-specific secrets and protection rules for production.

📖 **Full guide:** [.github/WORKFLOWS_GUIDE.md](.github/WORKFLOWS_GUIDE.md)

## 🎯 Common Use Cases

### Multi-Tenant SaaS Platform

```hcl
organisations = {
  "customer-1" = { ... }
  "customer-2" = { ... }
  "customer-3" = { ... }
}
```

### Enterprise with Multiple Brands

```hcl
organisations = {
  "brand-consumer" = {
    display_name  = "Consumer Brand"
    primary_color = "#FF0000"
  }
  "brand-business" = {
    display_name  = "Business Brand"
    primary_color = "#0000FF"
  }
}
```

### Microservices Architecture

```hcl
m2m_applications = {
  "user-service"    = { ... }
  "order-service"   = { ... }
  "payment-service" = { ... }
}

resource_servers = {
  "users-api"    = { identifier = "https://api.company.com/users" }
  "orders-api"   = { identifier = "https://api.company.com/orders" }
  "payments-api" = { identifier = "https://api.company.com/payments" }
}
```

## 🛠️ Available Modules

All modules are located in `infra/modules/`:

| Module              | Purpose                                                  | Location                          |
| ------------------- | -------------------------------------------------------- | --------------------------------- |
| **Tenant**          | Configure tenant-wide settings, branding, MFA, custom DB | `modules/tenant/`                 |
| **Organisation**    | Create B2B organisations with custom branding            | `modules/organisation/`           |
| **Web App**         | Configure web applications and SPAs                      | `modules/application/web-app/`    |
| **Native App**      | Configure native mobile applications (iOS/Android)       | `modules/application/native-app/` |
| **M2M App**         | Configure machine-to-machine applications                | `modules/application/m2m-app/`    |
| **Resource Server** | Configure API resource servers with scopes               | `modules/resource-server/`        |
| **OIDC Connection** | Configure enterprise OIDC federation                     | `modules/oidc-connection/`        |

### Using Modules Independently

You can also use individual modules in your own Terraform configurations:

```hcl
module "my-web-app" {
  source = "github.com/yourorg/terraform-idm-auth0//infra/modules/application/web-app"

  idm_domain            = "yourcompany.auth0.com"
  idm_m2m_client_id     = var.client_id
  idm_m2m_client_secret = var.client_secret

  idm_app_name     = "My Application"
  idm_app_desc     = "Application description"
  idm_app_callbacks = ["https://myapp.com/callback"]
  # ... more configuration
}
```

## 📊 Outputs

After applying, access resource information:

```bash
# View all organisation IDs
terraform output organisation_ids

# View application client IDs (sensitive output)
terraform output -json web_application_client_ids

# View API identifiers
terraform output resource_server_identifiers
```

Example output definitions are in [infra/outputs.tf](./infra/outputs.tf).

## 🔄 Exporting Existing Configuration

If you have an existing Auth0 tenant and want to manage it with Terraform:

### Option 1: Using Terraformer (Recommended)

[Terraformer](https://github.com/GoogleCloudPlatform/terraformer) can generate `.tf` files from your existing Auth0 configuration:

```bash
# Install Terraformer
brew install terraformer  # macOS

# Export Auth0 resources
terraformer import auth0 --resources=clients,resource_servers,connections \
  --domain=yourcompany.auth0.com \
  --client-id=YOUR_CLIENT_ID \
  --client-secret=YOUR_CLIENT_SECRET
```

### Option 2: Manual Import

Use `terraform import` to link existing resources:

```bash
# Import existing application
terraform import 'module.web_applications["portal"]' auth0_client:<client_id>

# Import existing organisation
terraform import 'module.organisations["div-a"]' auth0_organization:<org_id>
```

📖 **See:** [MIGRATION_GUIDE.md](./MIGRATION_GUIDE.md) for detailed import instructions

## 🚧 Upgrading Auth0 Provider

To upgrade the Auth0 Terraform provider:

1. **Update version in modules:**

   ```hcl
   terraform {
     required_providers {
       auth0 = {
         source  = "auth0/auth0"
         version = ">= 1.5.0"  # Update version here
       }
     }
   }
   ```

2. **Update lock file:**

   ```bash
   terraform init -upgrade
   ```

3. **Check for breaking changes:**
   - [Latest Version](https://registry.terraform.io/providers/auth0/auth0/latest)
   - [Migration Guide](https://github.com/auth0/terraform-provider-auth0/blob/main/MIGRATION_GUIDE.md)

## 💻 Development Tools

### Recommended VS Code Extensions

- [HashiCorp Terraform](https://marketplace.visualstudio.com/items?itemName=HashiCorp.terraform) - Syntax highlighting, validation, formatting
- [Terraform Autocomplete](https://marketplace.visualstudio.com/items?itemName=erd0s.terraform-autocomplete)

### Useful Commands

```bash
# Format all Terraform files
terraform fmt -recursive

# Validate configuration
terraform validate

# Show current state
terraform show

# List all resources in state
terraform state list

# View specific resource
terraform state show 'module.organisations["div-a"]'

# Generate dependency graph
terraform graph | dot -Tpng > graph.png
```

## 🆘 Troubleshooting

### Common Issues

| Issue                            | Solution                                         |
| -------------------------------- | ------------------------------------------------ |
| `Error: module not found`        | Run `terraform init` to download modules         |
| `Error: variables not set`       | Ensure you're using `-var-file` flag             |
| `Error: insufficient scopes`     | Grant full Management API scopes to M2M app      |
| `Error: resource already exists` | Use `terraform import` to link existing resource |
| `Error: state locked`            | Check for stale locks: `terraform force-unlock`  |

### Debug Mode

Enable detailed logging:

```bash
export TF_LOG=DEBUG
terraform apply -var-file="config/development.tfvars"
```

## 📚 Additional Resources

### Documentation

- [Quick Start Guide](./QUICKSTART.md) - Step-by-step setup in 5 minutes
- [Migration Guide](./MIGRATION_GUIDE.md) - Migrate from hardcoded config
- [Example Configuration](./infra/config/example.tfvars) - Complete example

### CI/CD & Automation

- [GitHub Workflows Guide](./.github/WORKFLOWS_GUIDE.md) - Complete CI/CD setup
- [Secrets Setup Guide](./.github/SECRETS_SETUP.md) - Configure GitHub secrets
- [Build Workflow](./.github/workflows/build.yaml) - Automated validation
- [Deploy Workflow](./.github/workflows/deploy.yaml) - Automated deployment

### External Resources

- [Auth0 Terraform Provider Docs](https://registry.terraform.io/providers/auth0/auth0/latest/docs)
- [Auth0 Documentation](https://auth0.com/docs)
- [Terraform Documentation](https://www.terraform.io/docs)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)

---

**Made with ❤️ for IAM Architects** | Powered by [Terraform](https://www.terraform.io/) & [Auth0](https://auth0.com/)
