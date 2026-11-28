# TEMPORARY — Pi-hole -> AdGuard Home migration.
#
# LAN DNS records moved from pihole_dns_record to adguard_rewrite (AdGuard Home
# on 192.168.1.2). The blocks below make Terraform forget the old Pi-hole
# records without contacting Pi-hole to delete them.
#
# After ONE successful apply of this root, delete this file and the `pihole`
# entry in terraform.tf's required_providers. Pi-hole can then be uninstalled.

provider "pihole" {
  url      = "http://192.168.1.29:8081"
  password = var.pihole_password
}

variable "pihole_password" {
  type      = string
  sensitive = true
}

removed {
  from = pihole_dns_record.cloudlift_autoconfig
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.cloudlift_autodiscover
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.cloudlift_mail
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.cloudlift_apex
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.cloudlift_dav
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.jellyfin
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.pass
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.headlamp
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.darek
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.freshrss
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.ecommerce
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.navidrome
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.infra_guy
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.qbittorrent
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.workspace
  lifecycle {
    destroy = false
  }
}

removed {
  from = pihole_dns_record.workspace_apex
  lifecycle {
    destroy = false
  }
}
