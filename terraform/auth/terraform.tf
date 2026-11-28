terraform {
  required_version = ">= 1.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
    kubectl = {
      source  = "gavinbunney/kubectl"
      version = "~> 1.14"
    }
    authentik = {
      source  = "goauthentik/authentik"
      version = "~> 2026.5"
    }
    vault = {
      source  = "hashicorp/vault"
      version = "~> 5.0"
    }
    ovh = {
      source  = "ovh/ovh"
      version = "2.7.0"
    }
    adguard = {
      source  = "gmichels/adguard"
      version = "1.7.1"
    }

    # TEMPORARY: only for removed blocks in pihole-migration.tf; delete with that file.
    pihole = {
      source  = "ryanwholey/pihole"
      version = "2.0.0-beta.1"
    }
  }

  backend "s3" {}
}
