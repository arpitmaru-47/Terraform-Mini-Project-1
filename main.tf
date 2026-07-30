terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

module "files" {
  for_each = toset(var.environment)

  source = "./modules/file"
  
  company     = var.company
  environment = each.value
  owner       = local.owner
}
