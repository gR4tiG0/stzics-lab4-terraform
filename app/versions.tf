terraform {
  cloud {
    organization = "stzics-lab4-prykhodko"
    workspaces {
      name = "auth0-webapp"
    }
  }
  required_providers {
    auth0 = {
      source  = "auth0/auth0"
      version = "~> 1.66"
    }
  }
}

provider "auth0" {}
