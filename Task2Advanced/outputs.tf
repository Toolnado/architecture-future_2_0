output "vm_id" {
  description = "ID виртуальной машины."
  value       = yandex_compute_instance.this.id
}

output "vm_name" {
  description = "Имя виртуальной машины."
  value       = yandex_compute_instance.this.name
}

output "internal_ip_address" {
  description = "Внутренний IP-адрес."
  value       = yandex_compute_instance.this.network_interface[0].ip_address
}

output "external_ip_address" {
  description = "Публичный IP-адрес или null, если NAT выключен."
  value       = try(yandex_compute_instance.this.network_interface[0].nat_ip_address, null)
}

output "attached_disk_id" {
  description = "ID подключаемого диска."
  value       = yandex_compute_disk.data.id
}
