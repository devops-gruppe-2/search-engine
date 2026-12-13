# Monitoring-dropletten som kode (Infrastructure as Code).
# Prometheus og Grafana skal køre på en anden server end appen: hvis app-dropletten går ned,
# skal vi stadig kunne se, hvad der skete.
#
# Kør fra denne mappe:
#   terraform init     henter DigitalOcean-provideren
#   terraform plan     viser hvad der bliver lavet, uden at gøre det
#   terraform apply    laver dropletten og firewallen
#
# API-tokenen læses fra miljøvariablen DIGITALOCEAN_TOKEN og står aldrig i Git.

terraform {
  required_version = ">= 1.5"

  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

provider "digitalocean" {}

# Alle SSH-nøgler, der ligger på vores DigitalOcean-konto, kommer på dropletten,
# så vi kan logge ind på samme måde som på app-dropletten
data "digitalocean_ssh_keys" "all" {}

resource "digitalocean_droplet" "monitoring" {
  name   = "whoknows-monitoring"
  region = var.region
  size   = var.size
  image  = var.image

  ssh_keys = data.digitalocean_ssh_keys.all.ssh_keys[*].id

  # Samme region som app-dropletten, så de er på samme private netværk (VPC).
  # Prometheus henter /metrics fra appen over det private netværk.

  # Installerer Docker, firewall og fail2ban første gang dropletten starter
  user_data = file("${path.module}/cloud-init.yml")

  tags = ["whoknows", "monitoring"]

  # cloud-init kører kun første gang. En ændring i den skal ikke slette og
  # genskabe den droplet, der kører (så mister vi Prometheus' data).
  lifecycle {
    ignore_changes = [user_data]
  }
}

# DigitalOceans firewall ligger foran dropletten. Den virker også for porte,
# som Docker åbner (dem går Docker uden om ufw for).
resource "digitalocean_firewall" "monitoring" {
  name        = "whoknows-monitoring"
  droplet_ids = [digitalocean_droplet.monitoring.id]

  # SSH
  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  # Grafana via Nginx (http sendes videre til https)
  inbound_rule {
    protocol         = "tcp"
    port_range       = "80"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  inbound_rule {
    protocol         = "tcp"
    port_range       = "443"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  # Ud må den alt: hente pakker, Docker-images og /metrics fra appen
  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "icmp"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}
