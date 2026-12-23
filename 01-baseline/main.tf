resource "azurerm_resource_group" "baseline" {
  name     = "rg-${var.prefix}-baseline"
  location = var.location

  tags = {
    project = "azure-security-iac"
    owner   = "gabe"
    managed = "terraform"
  }
}

