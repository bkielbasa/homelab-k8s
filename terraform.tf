terraform {
  required_version = ">= 1.0"

  required_providers {
    adguard = {
      source  = "gmichels/adguard"
      version = "1.7.1"
    }

    # TEMPORARY: only for removed blocks in pihole-migration.tf; delete with that file.
    pihole = {
      source  = "ryanwholey/pihole"
      version = "2.0.0-beta.1"
    }

    ovh = {
      source  = "ovh/ovh"
      version = "2.7.0"
    }
  }

  # Root state: apex DNS records and netbird pre-created records only.
  backend "s3" {
    bucket       = "homelab-terr"
    key          = "homelab-k8s/terraform.tfstate"
    region       = "eu-central-1"
    encrypt      = true
    profile      = "homelab"
    use_lockfile = true
  }
}
