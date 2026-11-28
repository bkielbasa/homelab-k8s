# DNS records for all services (both OVH public and AdGuard Home LAN).
# The domain is klimczak.xyz; LAN IP is 192.168.1.30 (MetalLB LB).

# ---------------------------------------------------------------------------
# Jellyfin (subdomain: media)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "jellyfin" {
  zone      = "klimczak.xyz"
  subdomain = "media"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "jellyfin" {
  domain = "media.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# Vaultwarden (subdomain: pass)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "vaultwarden" {
  zone      = "klimczak.xyz"
  subdomain = "pass"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "pass" {
  domain = "pass.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# Headlamp (subdomain: headlamp)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "headlamp" {
  zone      = "klimczak.xyz"
  subdomain = "headlamp"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "headlamp" {
  domain = "headlamp.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# Darek (subdomain: darek)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "darek" {
  zone      = "klimczak.xyz"
  subdomain = "darek"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "darek" {
  domain = "darek.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# FreshRSS (subdomain: rss)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "freshrss" {
  zone      = "klimczak.xyz"
  subdomain = "rss"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "freshrss" {
  domain = "rss.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# Ecommerce (subdomain: demo)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "ecommerce" {
  zone      = "klimczak.xyz"
  subdomain = "demo"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "ecommerce" {
  domain = "demo.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# Navidrome (subdomain: audio)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "navidrome" {
  zone      = "klimczak.xyz"
  subdomain = "audio"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "navidrome" {
  domain = "audio.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# infra-guy (subdomain: infra)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "infra_guy" {
  zone      = "klimczak.xyz"
  subdomain = "infra"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "infra_guy" {
  domain = "infra.klimczak.xyz"
  answer = "192.168.1.30"
}

# ---------------------------------------------------------------------------
# qBittorrent (subdomain: tor)
# ---------------------------------------------------------------------------
resource "ovh_domain_zone_record" "qbittorrent" {
  zone      = "klimczak.xyz"
  subdomain = "tor"
  fieldtype = "A"
  ttl       = 3600
  target    = var.public_ip
}

resource "adguard_rewrite" "qbittorrent" {
  domain = "tor.klimczak.xyz"
  answer = "192.168.1.30"
}
