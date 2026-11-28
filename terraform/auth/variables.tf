variable "vault_token" {
  type      = string
  sensitive = true
}

variable "vault_addr" {
  type    = string
  default = "https://vault.klimczak.xyz"
}

variable "adguard_username" {
  type = string
}

variable "adguard_password" {
  type      = string
  sensitive = true
}

variable "ovh_app_key" {
  type      = string
  sensitive = true
}

variable "ovh_app_secret" {
  type      = string
  sensitive = true
}

variable "ovh_consumer_key" {
  type      = string
  sensitive = true
}

variable "public_ip" {
  type    = string
  default = "212.87.243.126"
}

variable "authentik_url" {
  type    = string
  default = "https://authentik.klimczak.xyz"
}
