resource "yandex_compute_disk" "data" {
  name = "${var.vm_name}-data"
  type = var.attached_disk_type
  zone = var.zone
  size = var.attached_disk_size
}

resource "yandex_compute_instance" "this" {
  name                      = var.vm_name
  hostname                  = var.hostname
  zone                      = var.zone
  platform_id               = var.platform_id
  allow_stopping_for_update = true

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = var.boot_image_id
      type     = var.boot_disk_type
      size     = var.boot_disk_size
    }
  }

  secondary_disk {
    disk_id     = yandex_compute_disk.data.id
    device_name = "data"
    auto_delete = var.attached_disk_auto_delete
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
