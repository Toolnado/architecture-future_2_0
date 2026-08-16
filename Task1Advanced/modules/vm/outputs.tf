output "vm_id" {
  description = "Идентификатор созданной виртуальной машины."
  value       = yandex_compute_instance.this.id
}

output "vm_name" {
  description = "Имя виртуальной машины."
  value       = yandex_compute_instance.this.name
}

output "hostname" {
  description = "Имя хоста виртуальной машины."
  value       = yandex_compute_instance.this.hostname
}

output "internal_ip_address" {
  description = "Внутренний IP-адрес виртуальной машины."
  value       = yandex_compute_instance.this.network_interface[0].ip_address
}

output "external_ip_address" {
  description = "Публичный IP-адрес или null, если NAT отключён."
  value       = try(yandex_compute_instance.this.network_interface[0].nat_ip_address, null)
}

output "attached_disk_id" {
  description = "Идентификатор подключаемого диска с данными."
  value       = yandex_compute_disk.data.id
}
