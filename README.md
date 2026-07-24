# Day 3: AWS S3 Bucket Provisioning with Terraform

> **Quick Summary:** 
> Automated the provisioning of a secure **Amazon S3** bucket on AWS using **Terraform** as Infrastructure as Code (IaC). This module demonstrates AWS provider authentication, declarative resource configuration, and custom PowerShell CLI optimization for local development workflows.

---

## 📂 Repository Structure

```text
day03/
├── main.tf          # Core Terraform code for S3 provisioning
├── README.md        # Project documentation and troubleshooting guide
└── .gitignore       # Excludes local state and sensitive provider files
```

---

## 🏗️ High-Level Architecture

```text
┌────────────────────────────────┐       ┌────────────────────────┐       ┌──────────────────────────┐
│   Local Machine (PowerShell)   │       │   HashiCorp Terraform  │       │       AWS Cloud          │
│                                │       │                        │       │                          │
│  • main.tf (IaC Code)          │ ────► │  • tf init (Plugins)   │ ────► │  • Amazon S3 Bucket      │
│  • AWS CLI Credentials         │       │  • tf plan / tf apply  │       │  • Environment Tags      │
└────────────────────────────────┘       └────────────────────────┘       └──────────────────────────┘
```

---

## ⚙️ Core Terraform Workflow Explained

Understanding the standard Terraform lifecycle is critical for safely managing Infrastructure as Code (IaC). Each command plays a specific role in transitioning code from a local machine to live cloud resources.

| Command | Action (*What it does*) | Engineering Purpose (*Why we use it*) |
| :--- | :--- | :--- |
| **`tf init`** | Initializes the working directory and downloads required provider plugins. | **Prepares the Environment:** Scans `main.tf`, identifies required providers (e.g., `hashicorp/aws`), and downloads the matching binaries so Terraform can communicate with AWS APIs. |
| **`tf validate`** | Checks the configuration files for internal consistency and syntax errors. | **Prevents Runtime Failures:** Catches typos, missing arguments, or invalid HCL block formatting *before* making any network calls to AWS. |
| **`tf plan`** | Creates an execution plan by comparing desired code against live state. | **Ensures Predictability:** Generates a detailed preview showing exactly what will be added (`+`), modified (`~`), or destroyed (`-`). This prevents unintended destructive changes in production. |
| **`tf apply`** | Executes the proposed plan to create or modify cloud infrastructure. | **Deploys Infrastructure:** Translates the declarative HCL code into live AWS API requests, creating the target S3 bucket and saving the resource mapping into `terraform.tfstate`. |
| **`tf destroy`** | Removes all infrastructure tracked by the current state file. | **Cost Optimization & Cleanliness:** Teardowns provisioned resources when testing or temporary environments are no longer needed, preventing ongoing AWS charges. |

---

### Detailed Command Breakdown

#### 1. Initialization (`tf init`)

```powershell
tf init
```

---

## 🛠️ Implementation Details & Commands

<details>
<summary><b>1. Local Environment & PowerShell Setup</b> (Click to expand)</summary>

### Script Execution & Profile Customization

To streamline local development in Windows PowerShell, set the execution policy and register the native `tf` alias and auto-completer:

```powershell
# Allow local script execution for the current user
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Set up permanent alias and tab-completion inside $PROFILE
Set-Alias -Name tf -Value terraform
Register-ArgumentCompleter -Native -CommandName terraform, tf -ScriptBlock {
    param($wordToComplete, $commandAst,$cursorPosition)
    [System.Management.Automation.CompletionCompleters]::CompleteArgument($commandAst,$cursorPosition)
}
```

</details>

---

## 🚨 Possible Issues & Troubleshooting

<details>
<summary><b>Issue 1: PowerShell Script Execution Restricted</b> (Click to expand)</summary>

* **Symptom:** PowerShell threw a `PSSecurityException` stating scripts or profile files cannot be loaded because they are not digitally signed.
* **Root Cause:** Windows default PowerShell Execution Policy prevents unverified local scripts from running automatically.
* **Solution:** Relaxed the local user execution policy:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

</details>

---

## 💡 Key Takeaways

| Concept | Key Lesson | Real-World Impact |
| :--- | :--- | :--- |
| **Global Naming** | S3 bucket names must be globally unique across all AWS accounts worldwide. | Naming collisions require clear naming conventions in multi-tenant or enterprise environments. |
| **State Management** | Terraform tracks infrastructure in a state file (`terraform.tfstate`) mapped against live cloud APIs. | Always preview changes via `tf plan` before execution to prevent unintended drift or resource destruction. |
| **Cost Controls** | Teardown non-production infrastructure once testing concludes. | Running `tf destroy` prevents lingering resources from accumulating unexpected AWS charges. |

---

### 🔑 Core Highlights

* **Declarative IaC:** Terraform allows you to define the *desired state* of infrastructure without writing step-by-step imperational scripts.
* **Developer Experience:** Customizing PowerShell with aliases (`tf`) and native argument completers significantly accelerates local deployment testing.
* **Validation First:** Running syntax checks and execution plans ensures safety before executing write calls against cloud providers.