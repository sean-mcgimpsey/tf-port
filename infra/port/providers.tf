terraform {
  required_version = ">= 1.5.0"

  required_providers {
    port-labs = {
      source  = "port-labs/port-labs"
      version = "~> 2.0"
    }
  }
}

provider "port-labs" {
  client_id     = var.port_client_id
  client_secret = var.port_client_secret
  base_url      = var.port_base_url
  environment   = var.environment
}
