# Azure-Security-IaC
My path from manual Azure labs to secure infrastructure-as-code. Terraform modules, Checkov scans, and GitHub Actions pipelines.

# Network Baseline
I created an explicit deny-all inbound rule with the 4096 priority. The purpose of this rule is to provide least privilege in the network layer by overriding Azure's default VNet-wide allow `AllowVnetInBound`. This is going to limit any potential attacker lateral movement to only the paths I have explicitly allowed. Everything is denied, except for any HTTPS (port 443) traffic inside the VNet. 

# Logging & Scanning
I installed Checkov to scan my IaC for any potential vulnerabilities. My baseline deploys a virtual network that contains an app subnet and a management subnet. These are protected by 2 NSGs I created that each contain 2 mrules that work together to not permit any traffic that isn't HTTPS (from Port 443). 

Subscription activity logs (Administrative, Security, Policy) are sent to a Log Analytics workspace. This captures every change from any source, whether a portal click, a CLI command, or a Terraform deploy. It provides an audit trail, makes drift easy to trace back to who made it, and keeps logs beyond Azure's default 90-day retention.

I scanned the code with Checkov to catch misconfigurations before anything is deployed. The baseline passes all checks with zero findings.

# Remote State
Terraform state has been stored in an Azure Storage account with blob versioning, 7-day soft delete, TLS 1.2, and shared key access disabled, so access is Entra ID only. The backend is built from its own folder (00-backend) with local state, so the infrastructure that holds state can never be destroyed by the code it tracks. 