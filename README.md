# Azure-Security-IaC
My path from manual Azure labs to secure infrastructure-as-code. Terraform modules, Checkov scans, and GitHub Actions pipelines.

# Notes for Day 4: Network Baseline
I created an explicit deny-all inbound rule with the 4096 priority. The purpose of this rule is to provide least privilege in the network layer by overriding Azure's default VNet-wide allow `AllowVnetInBound`. This is going to limit any potential attacker lateral movement to only the paths I have explicitly allowed. Everything is denied, except for any HTTPS (port 443) traffic inside the VNet. 
