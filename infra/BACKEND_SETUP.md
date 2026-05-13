# Terraform Backend Configuration for GitHub Actions

Since you're deploying via **GitHub Actions workflows**, your Terraform state needs to be accessible by GitHub runners.

## 🎯 TL;DR - Recommended Setup

**Use Terraform Cloud** (free, no infrastructure needed):

1. Create account at [app.terraform.io](https://app.terraform.io/)
2. Create organization and workspaces (one per environment)
3. Add `TF_API_TOKEN` to GitHub Secrets
4. Create backend files pointing to your organization

✅ **Why:** Free tier, zero infrastructure, perfect GitHub integration, built-in state locking

---

## 📋 Quick Start: Terraform Cloud

### Step 1: Create Terraform Cloud Account

1. Go to [app.terraform.io](https://app.terraform.io/)
2. Sign up (can use your GitHub account)
3. Create an organization (e.g., `yourcompany`)

### Step 2: Create Workspaces

Create one workspace per environment:

- `auth0-development`
- `auth0-staging`
- `auth0-production`

### Step 3: Generate API Token

1. Go to **User Settings** → **Tokens**
2. Create token: **"GitHub Actions"**
3. Copy the token

### Step 4: Add GitHub Secret

In your repository:

- **Settings** → **Secrets and variables** → **Actions**
- New secret: `TF_API_TOKEN` = `<your-token>`

### Step 5: Create Backend Files

Create `backend.tf.dev`:

```hcl
terraform {
  cloud {
    organization = "yourcompany"  # Replace with your org name

    workspaces {
      name = "auth0-development"
    }
  }
}
```

Create `backend.tf.stg`:

```hcl
terraform {
  cloud {
    organization = "yourcompany"

    workspaces {
      name = "auth0-staging"
    }
  }
}
```

Create `backend.tf.prod`:

```hcl
terraform {
  cloud {
    organization = "yourcompany"

    workspaces {
      name = "auth0-production"
    }
  }
}
```

### Step 6: Update Workflow (if needed)

Add this to `deploy.yaml` under "Setup Terraform" step:

```yaml
- name: Setup Terraform
  uses: hashicorp/setup-terraform@v3
  with:
    terraform_version: "~1.5.0"
    cli_config_credentials_token: ${{ secrets.TF_API_TOKEN }} # Add this line
```

### Step 7: Done!

Your GitHub Actions workflow will now:

1. Authenticate with Terraform Cloud using `TF_API_TOKEN`
2. Copy the right backend file (`backend.tf.{env}` → `backend.tf`)
3. Store state in Terraform Cloud workspace
4. State is locked, versioned, and encrypted

✅ **No AWS/Azure infrastructure needed!**

---

## 🧪 Local Backend (Testing Only)

**Use when:** Testing locally on your machine (**not for GitHub Actions**)

⚠️ **Warning:** Local backend **does not work with GitHub Actions**. Each runner is ephemeral - the state file would be lost after each run.

### When to Use Local Backend

- ✅ Local development and testing on your laptop
- ✅ Quick proof-of-concept experiments
- ❌ **Never** for GitHub Actions deployments
- ❌ Team collaboration
- ❌ Production environments

### Setup

You don't need to create a backend file - Terraform uses local backend by default:

```bash
cd infra
terraform init
terraform plan -var-file="config/development.tfvars"
terraform apply -var-file="config/development.tfvars"
```

State is stored in `terraform.tfstate` (already in `.gitignore`).

**Optional:** Explicit local backend configuration with custom path:

```hcl
# backend.tf.local
terraform {
  backend "local" {
    path = "state/terraform-development.tfstate"
  }
}
```

---

## 🔄 How GitHub Workflow Uses Backend

The `deploy.yaml` workflow automatically selects the right backend file:

```yaml
- name: Configure Terraform Backend
  run: |
    cd infra
    if [ -f "backend.tf.${{ github.event.inputs.environment }}" ]; then
      cp backend.tf.${{ github.event.inputs.environment }} backend.tf
    fi
```

**Workflow:**

1. User selects environment (development/staging/production)
2. Workflow copies `backend.tf.{env}` → `backend.tf`
3. `terraform init` uses the backend configuration
4. State is stored in Terraform Cloud workspace

---

## 🔐 Security Best Practices

1. **Use Terraform Cloud** for GitHub Actions deployments
2. **Use separate workspaces** for each environment (dev/staging/prod)
3. **Restrict access** to Terraform Cloud workspaces with team permissions
4. **Rotate API tokens** periodically
5. **Don't commit backend.tf files** to git (use `.gitignore`)
6. **Enable state locking** to prevent concurrent runs (automatic with Terraform Cloud)

---

## ❓ Troubleshooting

**Error: "Backend initialization required"**

- Run `terraform init` after creating/modifying backend files

**Error: "Failed to authenticate with Terraform Cloud"**

- Ensure `TF_API_TOKEN` is configured in GitHub Secrets
- Verify the token hasn't expired
- Check token has access to the organization

**Error: "Workspace not found"**

- Check workspace name matches exactly in backend file
- Ensure workspace exists in Terraform Cloud
- Verify organization name is correct

**Error: "Error acquiring the state lock"**

- Another process is running terraform with this state
- Check Terraform Cloud UI for active runs
- Cancel stale runs if needed

**No backend file found during deployment**

- Ensure `backend.tf.{env}` exists for the environment you're deploying
- Check file naming matches exactly (dev, stg, prod)
- Backend file should be created from `backend.cloud.example`

**Local backend used accidentally in GitHub Actions**

- Terraform will start with empty state and try to recreate everything
- Always configure Terraform Cloud backend for GitHub Actions

---

## 📚 Additional Resources

- [Terraform Cloud Documentation](https://developer.hashicorp.com/terraform/cloud-docs)
- [Terraform Cloud Free Tier](https://www.terraform.io/cloud-docs/overview)
- [GitHub Actions with Terraform](https://developer.hashicorp.com/terraform/tutorials/automation/github-actions)
- [Terraform Backend Configuration](https://www.terraform.io/language/settings/backends/configuration)
