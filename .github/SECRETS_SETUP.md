# GitHub Secrets Setup - Quick Reference

## 📋 Checklist

Use this checklist when setting up a new organization or environment.

---

## Required GitHub Secrets

### ✅ Pre-requisites from Auth0

Before configuring GitHub secrets, ensure you have:

- [ ] Created Auth0 tenant
- [ ] Created M2M application for Terraform
- [ ] Granted **all Management API scopes** to M2M app
- [ ] Retrieved Client ID and Client Secret

---

## 🔐 Secrets to Configure

Navigate to: **Repository Settings → Secrets and variables → Actions**

### Backend Configuration (Choose One)

#### Option A: Terraform Cloud (Recommended)

```
✅ TF_API_TOKEN
   Example: <your-terraform-cloud-api-token>
   Where to find: Terraform Cloud → User Settings → Tokens
   Note: Required for Terraform Cloud backend
```

#### Option B: AWS S3 Backend

If using AWS S3 with GitHub OIDC (advanced):

- Configure GitHub OIDC provider in AWS
- No secrets needed (uses federated auth)

#### Option C: Azure Storage Backend

If using Azure Storage with GitHub OIDC (advanced):

- Configure GitHub OIDC in Azure
- Add: `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`

---

### Core Auth0 Secrets (Required)

```
✅ AUTH0_TENANT_ID
   Example: dev-abc123
   Where to find: Auth0 Dashboard → Tenant Settings

✅ AUTH0_TENANT_DOMAIN
   Example: yourcompany.auth0.com
   Where to find: Auth0 Dashboard → Tenant Settings

✅ AUTH0_CUSTOM_DOMAIN
   Example: auth.yourcompany.com
   Where to find: Auth0 Dashboard → Branding → Custom Domains

✅ AUTH0_TERRAFORM_CLIENT_ID
   Example: abc123xyz789...
   Where to find: M2M App → Settings → Client ID

✅ AUTH0_TERRAFORM_CLIENT_SECRET
   Example: xyz789abc123...
   Where to find: M2M App → Settings → Client Secret

✅ AUTH0_TENANT_NAME
   Example: MyCompany Identity Management
   Your choice: Pick a friendly name

✅ AUTH0_LOGO_URL
   Example: https://yourcompany.com/logo.png
   Your choice: Company logo URL

✅ AUTH0_SUPPORT_URL
   Example: https://yourcompany.com/support
   Your choice: Support page URL
```

### Optional Secrets

```
⭕ AUTH0_ENABLE_MFA
   Example: true
   Default: false

⭕ AUTH0_CUSTOMDB_IDP_URL
   Example: https://idp.yourcompany.com
   For custom database connections

⭕ AUTH0_CUSTOMDB_CLIENT_ID
   Example: custom-db-client-id
   For custom database connections

⭕ AUTH0_CUSTOMDB_CLIENT_SECRET
   Example: custom-db-secret
   For custom database connections
```

---

## 🌍 Multi-Environment Setup

### Option 1: Environment Secrets (Recommended)

For dev, staging, and production environments:

#### Step 1: Create Environments

1. Go to **Settings → Environments**
2. Click **New environment**
3. Create: `development`, `staging`, `production`

#### Step 2: Add Secrets to Each Environment

Repeat the secrets above for each environment, but with different values:

**Development:**

- `AUTH0_TENANT_DOMAIN`: `mycompany-dev.auth0.com`
- Uses dev tenant

**Staging:**

- `AUTH0_TENANT_DOMAIN`: `mycompany-stg.auth0.com`
- Uses staging tenant

**Production:**

- `AUTH0_TENANT_DOMAIN`: `mycompany.auth0.com`
- Uses production tenant
- Add **protection rules** ✅

#### Step 3: Configure Protection Rules (Production Only)

1. Select **production** environment
2. Enable **Required reviewers**
3. Add reviewers (DevOps/Security team)
4. Enable **Wait timer**: 5 minutes
5. Set **Deployment branches**: `main` only

---

### Option 2: Single Environment with Multiple Tenants

Use organization variables with environment prefixes:

```
AUTH0_DEV_TENANT_DOMAIN
AUTH0_DEV_TERRAFORM_CLIENT_ID
AUTH0_DEV_TERRAFORM_CLIENT_SECRET

AUTH0_PROD_TENANT_DOMAIN
AUTH0_PROD_TERRAFORM_CLIENT_ID
AUTH0_PROD_TERRAFORM_CLIENT_SECRET
```

_(Requires modifying workflows)_

---

## 🚀 Quick Setup Script

### Copy-Paste Values

Create a local file (DO NOT COMMIT):

**secrets.txt**

```bash
# Auth0 Secrets - DO NOT COMMIT THIS FILE
# Add to .gitignore immediately!

export AUTH0_TENANT_ID="your-tenant-id"
export AUTH0_TENANT_DOMAIN="yourcompany.auth0.com"
export AUTH0_CUSTOM_DOMAIN="auth.yourcompany.com"
export AUTH0_TERRAFORM_CLIENT_ID="your-client-id"
export AUTH0_TERRAFORM_CLIENT_SECRET="your-client-secret"
export AUTH0_TENANT_NAME="Your Company IAM"
export AUTH0_LOGO_URL="https://yourcompany.com/logo.png"
export AUTH0_SUPPORT_URL="https://yourcompany.com/support"
export AUTH0_ENABLE_MFA="false"
```

Then copy each value to GitHub Secrets UI.

---

## 🔍 Validation Checklist

After adding secrets:

- [ ] All required secrets added
- [ ] No typos in secret names
- [ ] No extra spaces in secret values
- [ ] Secret values are from correct environment
- [ ] M2M app has all Management API scopes
- [ ] Tenant domain is accessible
- [ ] Custom domain is verified (if using)

---

## 🧪 Test Your Setup

### Quick Test

1. Go to **Actions** tab
2. Run **Build & Validate** workflow
3. Check if it passes ✅

### Full Test

1. Create test organisation in `infra/config/development.tfvars`:

```hcl
organisations = {
  "test-org" = {
    name            = "test-org"
    display_name    = "Test Organization"
    logo_url        = "https://via.placeholder.com/150"
    primary_color   = "#0066CC"
    page_background = "#FFFFFF"
  }
}
```

2. Run **Deploy to Auth0** workflow
3. Select `development` environment
4. Review Terraform plan
5. Apply changes
6. Check Auth0 dashboard for new organization

7. Clean up:
   - Remove test-org from tfvars
   - Run deploy again to remove it

---

## 📊 Secrets Matrix

| Secret        | Dev | Staging | Prod | Notes                    |
| ------------- | --- | ------- | ---- | ------------------------ |
| TENANT_ID     | ✅  | ✅      | ✅   | Different per env        |
| TENANT_DOMAIN | ✅  | ✅      | ✅   | Different per env        |
| CLIENT_ID     | ✅  | ✅      | ✅   | Different per env        |
| CLIENT_SECRET | ✅  | ✅      | ✅   | Different per env        |
| TENANT_NAME   | ✅  | ✅      | ✅   | Can be same or different |
| LOGO_URL      | ✅  | ✅      | ✅   | Usually same             |
| SUPPORT_URL   | ✅  | ✅      | ✅   | Usually same             |
| ENABLE_MFA    | ❌  | ⚠️      | ✅   | Recommended for prod     |

---

## ⚠️ Common Mistakes

### ❌ Mistake 1: Wrong Secret Names

```
# WRONG
auth0_tenant_id

# CORRECT
AUTH0_TENANT_ID
```

### ❌ Mistake 2: Spaces in Values

```
# WRONG
"mycompany.auth0.com "  ← space at end

# CORRECT
"mycompany.auth0.com"
```

### ❌ Mistake 3: Using Development Credentials in Production

- Always use separate tenants for each environment
- Never reuse client secrets across environments

### ❌ Mistake 4: Insufficient M2M Scopes

- M2M app needs **ALL** Management API scopes
- Partial scopes will cause deployment failures

---

## 🔄 Rotating Secrets

### When to Rotate

- Quarterly (recommended)
- After employee departure
- After suspected compromise
- During security audits

### How to Rotate

1. **Create new M2M app in Auth0:**
   - Name: `Terraform Provisioning (New)`
   - Grant all Management API scopes

2. **Update GitHub Secrets:**
   - Update `AUTH0_TERRAFORM_CLIENT_ID`
   - Update `AUTH0_TERRAFORM_CLIENT_SECRET`

3. **Test deployment:**
   - Run deploy workflow
   - Verify successful deployment

4. **Delete old M2M app:**
   - Remove old M2M app from Auth0
   - Rename new app if desired

---

## 📞 Support

If you encounter issues:

1. **Check secret names:** Must match exactly (case-sensitive)
2. **Verify values:** No extra spaces, correct format
3. **Test Auth0 connection:** Use Auth0 CLI or API
4. **Review workflow logs:** Check for error messages
5. **Consult documentation:** See `.github/WORKFLOWS_GUIDE.md`

---

## ✅ Setup Complete!

Once all secrets are configured:

1. ✅ Secrets are added to GitHub
2. ✅ M2M app has correct scopes
3. ✅ Tenant is accessible
4. ✅ Test deployment successful

**You're ready to deploy!** 🚀

Run the **Deploy to Auth0** workflow to provision your Auth0 resources.
