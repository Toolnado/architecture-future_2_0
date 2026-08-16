variable "cloud_id" {
  description = "ID облака Yandex Cloud. Передаётся через переменную CI/CD."
  type        = string
}

variable "folder_id" {
  description = "ID каталога Yandex Cloud. Передаётся через переменную CI/CD."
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

variable "platform_id" {
  description = "Аппаратная платформа виртуальной машины."
  type        = string
  default     = "standard-v3"
}

variable "cores" {
  description = "Количество ядер."
  type        = number

  validation {
    condition     = var.cores > 0
    error_message = "Количество ядер должно быть больше нуля."
  }
}

variable "memory" {
  description = "Объём RAM в ГБ."
  type        = number

  validation {
    condition     = var.memory > 0
    error_message = "Объём RAM должен быть больше нуля."
  }
}

variable "core_fraction" {
  description = "Гарантированная доля CPU в процентах."
  type        = number
  default     = 100
}

variable "boot_image_id" {
  description = "ID образа загрузочного диска. Передаётся через переменную CI/CD."
  type        = string
}

variable "boot_disk_type" {
  description = "Тип загрузочного диска."
  type        = string
  default     = "network-hdd"
}

variable "boot_disk_size" {
  description = "Размер загрузочного диска в ГБ."
  type        = number

  validation {
    condition     = var.boot_disk_size > 0
    error_message = "Размер загрузочного диска должен быть больше нуля."
  }
}

variable "attached_disk_type" {
  description = "Тип подключаемого диска."
  type        = string
  default     = "network-hdd"
}

variable "attached_disk_size" {
  description = "Размер подключаемого диска в ГБ."
  type        = number

  validation {
    condition     = var.attached_disk_size > 0
    error_message = "Размер подключаемого диска должен быть больше нуля."
  }
}

variable "attached_disk_auto_delete" {
  description = "Удалять ли подключаемый диск вместе с ВМ."
  type        = bool
  default     = false
}

variable "subnet_id" {
  description = "ID подсети. Передаётся через переменную CI/CD."
  type        = string
}

variable "enable_nat" {
  description = "Создавать ли публичный IP-адрес."
  type        = bool
  default     = false
}

variable "ssh_user" {
  description = "Пользователь для подключения по SSH."
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ. Передаётся через секрет CI/CD."
  type        = string
  sensitive   = true
}

variable "preemptible" {
  description = "Использовать ли прерываемую ВМ."
  type        = bool
  default     = false
}
