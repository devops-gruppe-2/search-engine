output "public_ip" {
  description = "Til DNS-recorden monitoring.whoknows-gruppe2.dk og til SSH"
  value       = digitalocean_droplet.monitoring.ipv4_address
}

output "private_ip" {
  description = "Den adresse, app-dropletten skal tillade at hente /metrics fra"
  value       = digitalocean_droplet.monitoring.ipv4_address_private
}
