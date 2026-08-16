variable "cloud_id" {
  description = "Идентификатор облака Yandex Cloud."
  type        = string
}

variable "folder_id" {
  description = "Идентификатор каталога Yandex Cloud."
  type        = string
}

variable "vm_name" {
  description = "Имя виртуальной машины."
  type        = string
}

variable "hostname" {
  description = "Имя хоста виртуальной машины."
  type        = string
}

variable "zone" {
  description = "Зона доступности."
  type        = string
}

variable "cores" {
  description = "Количество ядер."
  type        = number
}

variable "memory" {
  description = "Объём RAM в ГБ."
  type        = number
}

variable "core_fraction" {
  description = "Гарантированная доля CPU в процентах."
  type        = number
}

variable "boot_disk" {
  description = "Параметры загрузочного диска."
  type = object({
    image_id = string
    type     = string
    size     = number
  })
}

variable "attached_disk" {
  description = "Параметры подключаемого диска."
  type = object({
    type        = string
    size        = number
    device_name = string
    auto_delete = bool
  })
}

variable "subnet_id" {
  description = "Идентификатор подсети."
  type        = string
}

variable "enable_nat" {
  description = "Создавать ли публичный IP-адрес."
  type        = bool
}

variable "ssh_user" {
  description = "Пользователь для SSH."
  type        = string
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ."
  type        = string
  sensitive   = true
}

variable "preemptible" {
  description = "Использовать ли прерываемую ВМ."
  type        = bool
}
