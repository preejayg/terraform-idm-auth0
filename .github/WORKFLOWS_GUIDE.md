# GitHub Workflows Guide

## Overview

This repository includes generic, reusable GitHub Actions workflows for validating and deploying Auth0 configurations via Terraform. These workflows are designed to work with any organization by using GitHub Secrets for configuration.

## Available Workflows

### 1. Build & Validate (`build.yaml`)

**Triggers:**

- Push to `main` branch
- Pull requests to `main` branch
- Manual trigger via workflow_dispatch

**What it does:**

- ✅ Validates Terraform syntax and configuration
- ✅ Runs security scanning with Checkov
- ✅ Runs linting with TFLint
- ✅ Creates GitHub releases on successful builds

**Usage:** Automatically runs on PR/push, no configuration needed.

---

### 2. Deploy to Auth0 (`deploy.yaml`)

**Triggers:**

- Manual trigger only (workflow_dispatch)

**What it does:**

- 📋 Creates Terraform plan
- 🚀 Applies changes to Auth0
- 📊 Generates deployment summary with outputs

**Usage:** Manual trigger from GitHub Actions UI

---

## Required GitHub Secrets

### Repository Secrets Setup

Navigate to: **Settings → Secrets and variables → Actions → Repository secrets**

#### Core Secrets (Required for All Environments)

| Secret Name                     | Description                     | Example Value                      |
| ------------------------------- | ------------------------------- | ---------------------------------- |
| `AUTH0_TENANT_ID`               | Your Auth0 tenant ID            | `dev-abc123`                       |
| `AUTH0_TENANT_DOMAIN`           | Auth0 tenant domain             | `yourcompany.auth0.com`            |
| `AUTH0_CUSTOM_DOMAIN`           | Custom domain (if configured)   | `auth.yourcompany.com`             |
| `AUTH0_TERRAFORM_CLIENT_ID`     | M2M app client ID for Terraform | `abc123...`                        |
| `AUTH0_TERRAFORM_CLIENT_SECRET` | M2M app client secret           | `xyz789...`                        |
| `AUTH0_TENANT_NAME`             | Friendly name for tenant        | `Your Company IAM`                 |
| `AUTH0_LOGO_URL`                | Company logo URL                | `https://yourcompany.com/logo.png` |
| `AUTH0_SUPPORT_URL`             | Support page URL                | `https://yourcompany.com/support`  |

#### Optional Secrets

| Secret Name                    | Description             | Default |
| ------------------------------ | ----------------------- | ------- |
| `AUTH0_ENABLE_MFA`             | Enable MFA (true/false) | `false` |
| `AUTH0_CUSTOMDB_IDP_URL`       | Custom DB IDP URL       | Empty   |
| `AUTH0_CUSTOMDB_CLIENT_ID`     | Custom DB client ID     | Empty   |
| `AUTH0_CUSTOMDB_CLIENT_SECRET` | Custom DB client secret | Empty   |

---

## Environment-Specific Configuration

### Option 1: Use Environment Secrets (Recommended)

For different environments (dev, staging, prod), use **GitHub Environments** with environment-specific secrets.

#### Setup Steps:

1. **Create Environments:**
   - Go to **Settings → Environments**
   - Create: `development`, `staging`, `production`

2. **Add Protection Rules (for production):**
   - ✅ Required reviewers
   - ✅ Wait timer
   - ✅ Deployment branches (only main)

3. **Add Environment-Specific Secrets:**
   - For each environment, add the secrets listed above
   - Values will differ per environment (different tenants)

**Example:**

- **development** environment → dev Auth0 tenant
- **staging** environment → staging Auth0 tenant
- **production** environment → production Auth0 tenant

---

### Option 2: Use Configuration Files

Keep organizations, applications, and APIs in tfvars files:

**File:** `infra/config/development.tfvars`

```hcl
# Tenant config comes from secrets
# Add your organizations, apps, etc. here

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
    name                         = "Business Portal"
    description                  = "Main portal"
    org_usage                    = "require"
    app_url                      = "https://portal-dev.yourcompany.com"
    callbacks                    = ["https://portal-dev.yourcompany.com/callback"]
    allowed_origins              = ["https://portal-dev.yourcompany.com"]
    allowed_logout_urls          = ["https://portal-dev.yourcompany.com"]
    web_origins                  = ["https://portal-dev.yourcompany.com"]
    oidc_backchannel_logout_urls = []
    enable_default_connection    = true
  }
}
```

The workflow will automatically merge:

1. Tenant secrets from GitHub Secrets
2. Resource definitions from `.tfvars` files

---

## How to Deploy

### Step 1: Prepare Auth0

1. **Create Auth0 Tenant** (via Auth0 Dashboard)
2. **Create M2M Application** for Terraform:
   - Name: "Terraform Provisioning"
   - Type: Machine to Machine
   - Grant **all Management API scopes**
3. **Get credentials:**
   - Client ID
   - Client Secret
   - Tenant Domain

### Step 2: Configure GitHub Secrets

1. Go to repository **Settings → Secrets and variables → Actions**
2. Click **New repository secret**
3. Add all required secrets (see table above)

### Step 3: Configure Resources

1. Edit `infra/config/development.tfvars` (or create for your environment)
2. Define organisations, applications, APIs
3. Commit and push

### Step 4: Run Deployment

1. Go to **Actions** tab
2. Select **Deploy to Auth0** workflow
3. Click **Run workflow**
4. Select environment: `development`, `staging`, or `production`
5. Choose auto-approve: `true` (for CI) or `false` (for manual review)
6. Click **Run workflow**

### Step 5: Review Deployment

1. Check workflow logs
2. Review Terraform plan output
3. If auto-approve is false, manually approve in Environments
4. View deployment summary in workflow

---

## Workflow Features

### Build Workflow

#### Validation Steps

- **Terraform Format Check**: Ensures code is properly formatted
- **Terraform Init**: Downloads providers and modules
- **Terraform Validate**: Validates configuration syntax

#### Security Scanning

- **Checkov**: Scans for security and compliance issues
- Continues even if issues found (won't block builds)

#### Linting

- **TFLint**: Terraform linting and best practices
- Continues even if issues found

#### Releases

- Automatically creates GitHub releases on main branch
- Tag format: `v{run_number}` (e.g., v42)
- Includes commit message and metadata

---

### Deploy Workflow

#### Plan Phase

1. Checks out code
2. Sets up Terraform
3. Configures backend (if environment-specific backend exists)
4. Creates temporary tfvars from GitHub Secrets
5. Merges with repository tfvars files
6. Runs `terraform plan`
7. Uploads plan artifact
8. Comments plan on PR (if triggered from PR)

#### Apply Phase

1. Downloads plan artifact
2. Runs `terraform apply` with the plan
3. Generates output summary
4. Creates deployment summary with:
   - Environment deployed to
   - Auth0 tenant URL
   - Deployer name
   - Timestamp

#### Safety Features

- ✅ Two-phase deployment (plan → apply)
- ✅ Environment protection rules
- ✅ Manual approval option
- ✅ Plan review before apply
- ✅ Artifact-based plan execution

---

## Backend Configuration

### Using Remote State

Configure Terraform backend for each environment:

**File:** `infra/backend.tf.dev`

```hcl
terraform {
  backend "s3" {
    bucket = "mycompany-terraform-state"
    key    = "auth0/dev/terraform.tfstate"
    region = "us-east-1"
  }
}
```

**File:** `infra/backend.tf.prod`

```hcl
terraform {
  backend "s3" {
    bucket = "mycompany-terraform-state"
    key    = "auth0/prod/terraform.tfstate"
    region = "us-east-1"
  }
}
```

Backend authentication handled by GitHub Actions OIDC or credentials.

---

## Advanced Configuration

### Custom Terraform Version

Edit workflows to change Terraform version:

```yaml
- name: Setup Terraform
  uses: hashicorp/setup-terraform@v3
  with:
    terraform_version: "~1.6.0" # Change here
```

### Additional Environment Variables

Add to workflow env section:

```yaml
env:
  TF_VAR_env: ${{ github.event.inputs.environment }}
  TF_VAR_custom_variable: ${{ secrets.CUSTOM_VALUE }}
```

### Slack Notifications

Add to end of deploy workflow:

```yaml
- name: Notify Slack
  if: always()
  uses: slackapi/slack-github-action@v1
  with:
    channel-id: "deployments"
    slack-message: "Deployment to ${{ github.event.inputs.environment }}: ${{ job.status }}"
  env:
    SLACK_BOT_TOKEN: ${{ secrets.SLACK_BOT_TOKEN }}
```

---

## Troubleshooting

### Issue: "Missing GitHub Secret"

**Solution:** Ensure all required secrets are configured in GitHub Settings

### Issue: "Terraform plan shows unexpected changes"

**Solution:**

- Check that tfvars file matches current Auth0 state
- Review Terraform plan output carefully
- Consider importing existing resources

### Issue: "Backend initialization failed"

**Solution:**

- Ensure backend configuration is correct
- Check S3 bucket exists and is accessible
- Verify AWS credentials (if using S3)

### Issue: "Auth0 authentication failed"

**Solution:**

- Verify `AUTH0_TERRAFORM_CLIENT_ID` and `AUTH0_TERRAFORM_CLIENT_SECRET`
- Ensure M2M app has Management API scopes
- Check tenant domain is correct

---

## Security Best Practices

### 1. Protect Secrets

- ✅ Never commit secrets to repository
- ✅ Use GitHub Secrets for all sensitive data
- ✅ Rotate credentials regularly
- ✅ Use environment-specific secrets

### 2. Use Environment Protection

- ✅ Require approvals for production
- ✅ Limit who can approve deployments
- ✅ Use deployment branches

### 3. Review Plans

- ✅ Always review Terraform plans before applying
- ✅ Set `auto_approve: false` for production
- ✅ Use manual approval gates

### 4. Audit Trail

- ✅ GitHub Actions logs all deployments
- ✅ Track who deployed what and when
- ✅ Use GitHub releases for versioning

---

## Example: Complete Setup

### 1. GitHub Secrets

```
AUTH0_TENANT_ID=dev-xyz123
AUTH0_TENANT_DOMAIN=mycompany-dev.auth0.com
AUTH0_TERRAFORM_CLIENT_ID=abc123xyz...
AUTH0_TERRAFORM_CLIENT_SECRET=secret123...
AUTH0_TENANT_NAME=MyCompany IAM
AUTH0_LOGO_URL=https://mycompany.com/logo.png
AUTH0_SUPPORT_URL=https://mycompany.com/support
```

### 2. Configuration File

**infra/config/development.tfvars**

```hcl
organisations = {
  "sales" = {
    name            = "sales-division"
    display_name    = "Sales Division"
    logo_url        = "https://mycompany.com/sales-logo.png"
    primary_color   = "#0066CC"
    page_background = "#FFFFFF"
  }
}

web_applications = {
  "crm" = {
    name          = "CRM Portal"
    description   = "Customer Relationship Management"
    org_usage     = "require"
    app_url       = "https://crm-dev.mycompany.com"
    callbacks     = ["https://crm-dev.mycompany.com/callback"]
    # ... rest of config
  }
}
```

### 3. Deploy

1. Go to Actions
2. Run "Deploy to Auth0"
3. Select "development"
4. Review plan
5. Approve and apply

---

## Resources

- [Terraform Auth0 Provider](https://registry.terraform.io/providers/auth0/auth0/latest/docs)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [GitHub Environments](https://docs.github.com/en/actions/deployment/targeting-different-environments/using-environments-for-deployment)
- [Auth0 Management API](https://auth0.com/docs/api/management/v2)

---

## Support

For issues or questions:

1. Check this guide
2. Review workflow logs
3. Check [QUICKSTART.md](../QUICKSTART.md)
4. Review [MIGRATION_GUIDE.md](../MIGRATION_GUIDE.md)
