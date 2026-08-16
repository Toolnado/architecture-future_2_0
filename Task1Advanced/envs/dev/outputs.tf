output "vm_id" {
  description = "Идентификатор ВМ."
  value       = module.vm.vm_id
}

output "vm_name" {
  description = "Имя ВМ."
  value       = module.vm.vm_name
}

output "internal_ip_address" {
  description = "Внутренний IP-адрес ВМ."
  value       = module.vm.internal_ip_address
}

output "external_ip_address" {
  description = "Публичный IP-адрес ВМ."
  value       = module.vm.external_ip_address
}

output "attached_disk_id" {
  description = "Идентификатор подключаемого диска."
  value       = module.vm.attached_disk_id
}
