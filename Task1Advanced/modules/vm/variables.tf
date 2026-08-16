variable "vm_name" {
  description = "Имя виртуальной машины."
  type        = string
}

variable "hostname" {
  description = "Имя хоста внутри виртуальной машины."
  type        = string
}

variable "description" {
  description = "Описание виртуальной машины."
  type        = string
  default     = "Managed by Terraform"
}

variable "zone" {
  description = "Зона доступности Yandex Cloud."
  type        = string
}

variable "platform_id" {
  description = "Идентификатор аппаратной платформы ВМ."
  type        = string
  default     = "standard-v3"
}

variable "cores" {
  description = "Количество виртуальных ядер процессора."
  type        = number

  validation {
    condition     = var.cores > 0
    error_message = "Количество ядер должно быть больше нуля."
  }
}

variable "memory" {
  description = "Объём оперативной памяти в ГБ."
  type        = number

  validation {
    condition     = var.memory > 0
    error_message = "Объём RAM должен быть больше нуля."
  }
}

variable "core_fraction" {
  description = "Гарантированная доля использования CPU в процентах."
  type        = number
  default     = 100
}

variable "boot_disk" {
  description = "Параметры загрузочного диска."
  type = object({
    image_id = string
    type     = string
    size     = number
  })

  validation {
    condition     = var.boot_disk.size > 0
    error_message = "Размер загрузочного диска должен быть больше нуля."
  }
}

variable "attached_disk" {
  description = "Параметры подключаемого диска с данными."
  type = object({
    type        = string
    size        = number
    device_name = string
    auto_delete = bool
  })

  validation {
    condition     = var.attached_disk.size > 0
    error_message = "Размер подключаемого диска должен быть больше нуля."
  }
}

variable "subnet_id" {
  description = "Идентификатор существующей подсети для сетевого интерфейса ВМ."
  type        = string
}

variable "enable_nat" {
  description = "Создавать ли публичный IP-адрес."
  type        = bool
  default     = false
}

variable "ssh_user" {
  description = "Имя пользователя для подключения по SSH."
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "Публичный SSH-ключ пользователя."
  type        = string
  sensitive   = true
}

variable "preemptible" {
  description = "Использовать ли прерываемую ВМ."
  type        = bool
  default     = false
}

variable "allow_stopping_for_update" {
  description = "Разрешить Terraform останавливать ВМ при изменении её параметров."
  type        = bool
  default     = true
}
