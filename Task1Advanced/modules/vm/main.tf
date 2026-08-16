terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.140.0, < 1.0.0"
    }
  }
}

resource "yandex_compute_disk" "data" {
  name = "${var.vm_name}-data"
  type = var.attached_disk.type
  zone = var.zone
  size = var.attached_disk.size
}

resource "yandex_compute_instance" "this" {
  name                      = var.vm_name
  hostname                  = var.hostname
  description               = var.description
  zone                      = var.zone
  platform_id               = var.platform_id
  allow_stopping_for_update = var.allow_stopping_for_update

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = var.boot_disk.image_id
      type     = var.boot_disk.type
      size     = var.boot_disk.size
    }
  }

  secondary_disk {
    disk_id     = yandex_compute_disk.data.id
    device_name = var.attached_disk.device_name
    auto_delete = var.attached_disk.auto_delete
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = var.enable_nat
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }

  scheduling_policy {
    preemptible = var.preemptible
  }
}
