# Auth0 Terraform - Quick Start Guide

## For IAM Architects Setting Up Auth0 Tenancy

This is a **generic, reusable Auth0 Terraform configuration** that any company can use to provision and manage Auth0 resources.

## 🚀 Quick Start (5 Minutes)

### 1. Prerequisites

- Auth0 tenant created (via Auth0 dashboard)
- M2M Application created for Terraform (in Auth0 dashboard)
- Terraform >= 1.3.0 installed

### 2. Get Your Auth0 Credentials

From your Auth0 dashboard, get:

- Tenant Domain (e.g., `yourcompany.auth0.com`)
- Terraform M2M Client ID
- Terraform M2M Client Secret
- Tenant ID

### 3. Create Your Configuration

```bash
# Copy the example configuration
cp infra/config/example.tfvars infra/config/production.tfvars

# Edit with your values
vim infra/config/production.tfvars
```

### 4. Configure Your Resources

Edit `production.tfvars`:

```hcl
tenant = {
  tenant_id               = "your-tenant-id"
  tenant_domain           = "yourcompany.auth0.com"
  custom_domain           = "auth.yourcompany.com"
  terraform_client_id     = "YOUR_CLIENT_ID"
  terraform_client_secret = "YOUR_CLIENT_SECRET"
  tenant_name             = "Your Company IAM"
  logo_url                = "https://yourcompany.com/logo.png"
  support_url             = "https://yourcompany.com/support"
  enable_mfa              = false
}

organisations = {
  "division-a" = {
    name            = "division-a"
    display_name    = "Division A"
    logo_url        = "https://yourcompany.com/logo-a.png"
    primary_color   = "#0066CC"
    page_background = "#F5F5F5"
  }
}

web_applications = {
  "portal" = {
    name          = "Business Portal"
    description   = "Main portal"
    org_usage     = "require"
    app_url       = "https://portal.yourcompany.com"
    callbacks     = ["https://portal.yourcompany.com/callback"]
    # ... see example.tfvars for all options
  }
}
```

### 5. Deploy

```bash
cd infra

# Initialize Terraform
terraform init

# Preview changes
terraform plan -var-file="config/production.tfvars"

# Apply configuration
terraform apply -var-file="config/production.tfvars"
```

## 📋 What Resources Can You Configure?

| Resource Type           | Description                          | Example Use Case                    |
| ----------------------- | ------------------------------------ | ----------------------------------- |
| **Tenant**              | Base Auth0 tenant settings           | Company-wide branding, MFA settings |
| **Organisations**       | B2B organisations within your tenant | Business units, partners, customers |
| **Web Applications**    | SPAs and web apps                    | Business portals, admin dashboards  |
| **Native Applications** | Mobile apps                          | iOS and Android apps                |
| **M2M Applications**    | Service-to-service                   | Backend services, integrations      |
| **Resource Servers**    | APIs that require auth               | REST APIs, GraphQL endpoints        |
| **OIDC Connections**    | Enterprise identity federation       | Partner SSO, enterprise OIDC        |

## 🏗️ Architecture

```
Auth0 Tenant
├── Organisations (B2B)
│   ├── Division A
│   ├── Division B
│   └── Partner Orgs
├── Applications
│   ├── Web Apps (SPA/Web)
│   ├── Native Apps (Mobile)
│   └── M2M Apps (Services)
├── Resource Servers (APIs)
└── Connections
    ├── Default User DB
    └── OIDC Connections (Enterprise)
```

## 📝 Configuration Examples

### Multi-Region Setup

```hcl
organisations = {
  "us-region" = {
    name         = "us-region"
    display_name = "United States Region"
    # ...
  }
  "eu-region" = {
    name         = "eu-region"
    display_name = "European Region"
    # ...
  }
  "apac-region" = {
    name         = "apac-region"
    display_name = "Asia Pacific Region"
    # ...
  }
}
```

### Multiple Applications

```hcl
web_applications = {
  "customer-portal" = { ... }
  "admin-dashboard" = { ... }
  "reporting-app"   = { ... }
}

native_applications = {
  "mobile-app-ios"     = { ... }
  "mobile-app-android" = { ... }
}

m2m_applications = {
  "backend-api"   = { ... }
  "data-sync"     = { ... }
  "notification"  = { ... }
}
```

### Multiple APIs

```hcl
resource_servers = {
  "public-api" = {
    name       = "Public API"
    identifier = "https://api.yourcompany.com"
    scopes     = [...]
  }
  "internal-api" = {
    name       = "Internal API"
    identifier = "https://internal.yourcompany.com"
    scopes     = [...]
  }
}
```

## 🔐 Security Best Practices

### 1. Never Commit Secrets

```bash
# .gitignore
*.tfvars.secret
*.tfstate
.terraform/
```

### 2. Use Secret Management

Store in Vault:

```
/<cluster>/<env>/terraform-idm-b2b-auth0/terraform-idm-b2b-secret
```

### 3. Environment Separation

```
config/
├── development.tfvars   # Dev tenant
├── staging.tfvars       # Staging tenant
└── production.tfvars    # Production tenant
```

### 4. Enable MFA

```hcl
tenant = {
  enable_mfa = true  # Recommended for production
}
```

## 📊 Outputs

After applying, you can access created resource IDs:

```bash
# Get organisation IDs
terraform output organisation_ids

# Get application client IDs (sensitive)
terraform output -json web_application_client_ids

# Get API identifiers
terraform output resource_server_identifiers
```

## 🎯 Common Use Cases

### Use Case 1: Multi-Tenant SaaS

```hcl
organisations = {
  "customer-acme"  = { ... }
  "customer-globex" = { ... }
  "customer-initech" = { ... }
}
```

### Use Case 2: Enterprise with Multiple Brands

```hcl
organisations = {
  "brand-a" = {
    display_name    = "Brand A"
    logo_url        = "brand-a-logo.png"
    primary_color   = "#FF0000"
  }
  "brand-b" = {
    display_name    = "Brand B"
    logo_url        = "brand-b-logo.png"
    primary_color   = "#0000FF"
  }
}
```

### Use Case 3: Microservices Architecture

```hcl
m2m_applications = {
  "user-service"    = { ... }
  "order-service"   = { ... }
  "payment-service" = { ... }
}

resource_servers = {
  "user-api"    = { identifier = "https://api.company.com/users" }
  "order-api"   = { identifier = "https://api.company.com/orders" }
  "payment-api" = { identifier = "https://api.company.com/payments" }
}
```

## 🧩 Module Reference

All modules are in `infra/modules/`:

| Module          | Path                             | Purpose                   |
| --------------- | -------------------------------- | ------------------------- |
| Tenant          | `modules/tenant`                 | Configure tenant settings |
| Organisation    | `modules/organisation`           | Create B2B organisations  |
| Web App         | `modules/application/web-app`    | Create web applications   |
| Native App      | `modules/application/native-app` | Create mobile apps        |
| M2M App         | `modules/application/m2m-app`    | Create service apps       |
| Resource Server | `modules/resource-server`        | Configure APIs            |
| OIDC Connection | `modules/oidc-connection`        | Setup federation          |

## 📚 Additional Resources

- [Migration Guide](./MIGRATION_GUIDE.md) - Migrate from old hardcoded config
- [Example Configuration](./infra/config/example.tfvars) - Complete example
- [Auth0 Terraform Provider](https://registry.terraform.io/providers/auth0/auth0/latest/docs)
- [Auth0 Documentation](https://auth0.com/docs)

## 🆘 Troubleshooting

### Error: "module not found"

```bash
terraform init  # Re-initialize modules
```

### Error: "variables not set"

```bash
# Always specify tfvars file
terraform plan -var-file="config/production.tfvars"
```

### Error: "insufficient scopes"

Ensure your Terraform M2M app has these scopes:

- `read:clients`
- `create:clients`
- `update:clients`
- `delete:clients`
- (and similar for other resources)

## ✅ Validation Checklist

Before applying to production:

- [ ] Secrets stored securely (Vault)
- [ ] `.tfvars` files NOT in git (if they contain secrets)
- [ ] MFA enabled for production
- [ ] Custom domain configured
- [ ] Backup created (`terraform state pull > backup.tfstate`)
- [ ] Plan reviewed (`terraform plan`)
- [ ] All URLs correct (no localhost in prod)
- [ ] Logo URLs accessible
- [ ] Callback URLs match application URLs

## 🎓 Learning Path

1. ✅ Read this Quick Start
2. Review `example.tfvars`
3. Review module documentation in `modules/*/README.md`
4. Create development environment first
5. Test thoroughly
6. Deploy to staging
7. Deploy to production

## 💡 Tips

- Start small: Configure tenant + 1 org + 1 app
- Use descriptive keys in maps
- Keep environments consistent
- Test in dev before prod
- Use Terraform workspaces for multiple environments
- Run `terraform fmt` to format code
- Run `terraform validate` before applying

## 🤝 Contributing

When adding new modules or features:

1. Keep generic (no company-specific code)
2. Use variables for all configurations
3. Add examples
4. Update documentation

---

**Ready to get started?** Copy `example.tfvars`, customize it, and run `terraform apply`! 🚀
