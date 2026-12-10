variable "region" {
  description = "Samme region som app-dropletten (ams3), så de deler det private netværk"
  type        = string
  default     = "ams3"
}

variable "size" {
  description = "1 GB RAM: Grafana bruger ca. 370 MB og Prometheus ca. 40 MB"
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "image" {
  description = "Ubuntu LTS"
  type        = string
  default     = "ubuntu-24-04-x64"
}
