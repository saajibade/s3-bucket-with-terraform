
# Day 3: AWS S3 Bucket Provisioning with Terraform

## 📌 Project Overview
## 📂 Repository Structure
```text
day03/
├── main.tf          # Core Terraform code for S3 provisioning
├── README.md        # Project documentation and troubleshooting guide
└── .gitignore       # Excludes local state and sensitive provider files
This module focuses on authenticating Terraform with AWS and provisioning an Amazon S3 (Simple Storage Service) bucket using Infrastructure as Code (IaC). It details the step-by-step setup process, credential configuration, and real-world troubleshooting encountered while configuring PowerShell environments and provider versions.

---

## 🛠️ Step-by-Step Implementation

### Step 1: Install & Verify Prerequisites
1. **Install Terraform CLI:** Download and install Terraform on Windows.
2. **Install AWS CLI:** Install via Winget/Chocolatey or official MSI installer:
   ```powershell
   winget install Amazon.AWSCLI

  ### Configure AWS Credentials: Set up authentication locally so Terraform can interact with AWS APIs:
   
   aws configure
   ### Provide your AWS Access Key ID, AWS Secret Access Key, default region (e.g., us-east-1), and output format (json).
   #### Configure Local Environment & PowerShell Profile
   #### To streamline local development in Windows PowerShell / VS Code:

    #### Allow execution of local scripts by updating the Execution Policy:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

#### Set up a permanent alias (tf) and tab-completion inside the PowerShell profile ($PROFILE):
## Powershell
Set-Alias -Name tf -Value terraform
Register-ArgumentCompleter -Native -CommandName terraform, tf -ScriptBlock {
    param($wordToComplete, $commandAst,$cursorPosition)
    [System.Management.Automation.CompletionCompleters]::CompleteArgument($commandAst,$cursorPosition)
}

### Step 3: Write the Infrastructure Code (main.tf)
### Create a main.tf file inside the Startup/day03 directory:

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create S3 Bucket
resource "aws_s3_bucket" "first_bucket" {
  bucket = "techtutorialswithsam-bucket"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}


#### Step 4: Execute Terraform Workflow
Initialize Working Directory: Download the AWS provider plugin:

tf init
## Validate Configuration: Ensure syntax and block structure are valid:
tf validate
## Generate Execution Plan: Review resources before creation:
tf plan
### Apply Changes: Deploy the S3 bucket to AWS:
tf apply

### Clean Up / Destroy: Teardown resources when finished to avoid unwanted charges:
tf destroy



### 🚨 Possible Issues & Troubleshooting
During the execution of this project, several real-world environmental and configuration errors were encountered and resolved:

Issue 1: PowerShell Script Execution Restricted
Symptom: PowerShell threw a PSSecurityException stating scripts or profile files cannot be loaded because they are not digitally signed.

Root Cause: Windows default PowerShell Execution Policy prevents unverified local scripts from executing automatically.

Solution: Relaxed the local user execution policy using:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

### Issue 2: Invalid PowerShell Alias Syntax
Symptom: Running alias tf=terraform threw an ItemNotFoundException (Get-Alias).

Root Cause: Using Linux/Bash alias syntax inside PowerShell.

Solution: Used PowerShell's native cmdlet Set-Alias:
Set-Alias -Name tf -Value terraform

### Issue 3: terraform -install-autocomplete Failed
Symptom: terraform -install-autocomplete reported Did not find any shells to install.

Root Cause: HashiCorp's built-in autocomplete command only supports Linux/macOS shells (Bash/Zsh).

Solution: Registered a native argument completer for PowerShell inside $PROFILE using Register-ArgumentCompleter.

### 💡 Key Takeaways
Global Naming: S3 bucket names must be globally unique across all AWS accounts worldwide.

State Management: Always track changes via tf plan before execution to ensure expected behavior.

Cost Controls: Always execute tf destroy after testing to prevent lingering resources from incurring charges.