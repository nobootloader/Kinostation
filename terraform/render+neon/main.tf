terraform {
  required_providers {
    render = {
      source  = "render-oss/render"
      version = "1.9.2"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
    neon = {
      source  = "neondatabase/neon"
      version = "0.19.0-beta.4"
    }
  }
}

provider "render" {
  # Configuration optionse
}
provider "azurerm" {
  features {}
}
provider "neon" {}

locals {
  frontend_name = "${var.app_name}-${var.environment}-frontend"
  backend_name  = "${var.app_name}-${var.environment}-backend"
}

resource "render_project" "kinostation" {
  name = "kinostation"
  environments = {
    "production" : {
      name : "production",
      protected_status : "unprotected"
    },
  }
}
