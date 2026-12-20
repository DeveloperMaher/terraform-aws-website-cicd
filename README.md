<div align="center">

# 🚀 Terraform AWS Static Website with GitHub Actions CI/CD

Automated infrastructure provisioning and static website deployment on **AWS S3** using **Terraform** and **GitHub Actions**, complete with a remote S3 backend and a manual approval gate for production deployments.

</div>

---

## 🏗️ Architecture & Workflow

```text
Push to `main`
      │
      ▼
┌───────────────────────────┐
│  Phase 1: Terraform Plan  │  ──► Runs `init`, `validate`, `plan`
└───────────────────────────┘      Saves `tfplan` as a workflow artifact
      │
      ▼
┌───────────────────────────┐
│   Manual Approval Gate    │  ──► Pauses at `production` environment
└───────────────────────────┘      Requires reviewer approval in GitHub
      │
      ▼
┌───────────────────────────┐
│ Phase 2: Terraform Apply  │  ──► Downloads `tfplan` & deploys to AWS S3
└───────────────────────────┘      Syncs `index.html` & `style.css`
```

### Key Features
* **Infrastructure as Code (IaC):** Provisions an S3 bucket configured for static website hosting, public read access, and bucket policies using Terraform (`hashicorp/aws ~> 5.0`).
* **Automated File Syncing:** Tracks file changes via `etag = filemd5(...)` and automatically updates `index.html` and `style.css` in S3 on change.
* **Remote State Management:** Stores `terraform.tfstate` securely in a dedicated S3 backend (`maher-terraform-state-bucket-2026`) in `eu-central-1`.
* **Safe CI/CD with Approval Gate:** Separates `terraform plan` and `terraform apply` into two jobs, passing the exact plan artifact (`tfplan`) and requiring manual approval via the `production` GitHub Environment before applying changes.

---

## 📁 Project Structure

```text
terraform-aws-website-cicd/
├── .github/
│   └── workflows/
│       └── deploy.yml        # GitHub Actions CI/CD pipeline
├── terraform/
│   ├── main.tf               # S3 website bucket, policies, and static file objects
│   ├── outputs.tf            # Outputs the live S3 website endpoint URL
│   └── providers.tf          # AWS provider and remote S3 backend configuration
├── website/
│   ├── index.html            # Main webpage
│   └── style.css             # Stylesheet
└── .gitignore
```

---

## ⚙️ Prerequisites & Setup

### 1. AWS Setup
1. **Create a Remote State Bucket:** Ensure an S3 bucket named `maher-terraform-state-bucket-2026` exists in `eu-central-1` (with versioning enabled recommended) to store the Terraform state.
2. **IAM Credentials:** Create an IAM user or role with permissions to manage S3 buckets, bucket policies, public access blocks, and objects.

### 2. GitHub Repository Configuration
1. **Add Repository Secrets:** Go to **Settings > Secrets and variables > Actions** and add:
   * `AWS_ACCESS_KEY_ID`
   * `AWS_SECRET_ACCESS_KEY`
2. **Configure Production Environment:** Go to **Settings > Environments**, create/select `production`, enable **Required reviewers**, and add yourself to enforce manual approval before `terraform apply` runs.

---

## 🚀 Usage

### Automated Deployment (CI/CD)
1. Make changes to files inside `website/` or `terraform/`.
2. Commit and push to the `main` branch:
   ```bash
   git add .
   git commit -m "Update website content"
   git push origin main
   ```
3. Open the **Actions** tab in GitHub, inspect the **Terraform Plan** output, and click **Review deployments** to approve the **Terraform Apply** job.

### Local Development
To run Terraform commands locally from the `terraform/` directory:
```bash
cd terraform
terraform init
terraform plan
terraform apply
```

---

## 🌐 Live Output

After deployment completes, Terraform outputs the live static website endpoint:
```text
website_url = "http://amazonaws.com"
```
---

## 👤 Author

**Maher** — Full-Stack Developer

- 🐙 GitHub: [@DeveloperMaher](https://github.com/DeveloperMaher)
- 💼 LinkedIn: [Maher Shalash](https://www.linkedin.com/in/maher-shalash/)
- 📧 Email: [m.shalash@outlook.de](mailto:m.shalash@outlook.de)


---

<div align="center">

**⭐ If this project helped you learn GitHub Actions CI/CD, consider giving it a star.**

*Built with ☕, Terraform & GitHub Actions CI/CD, and a lot of `git push`*

</div>