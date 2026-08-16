terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.140.0, < 1.0.0"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
}

module "vm" {
  source = "../../modules/vm"

  vm_name        = var.vm_name
  hostname       = var.hostname
  zone           = var.zone
  cores          = var.cores
  memory         = var.memory
  core_fraction  = var.core_fraction
  boot_disk      = var.boot_disk
  attached_disk  = var.attached_disk
  subnet_id      = var.subnet_id
  enable_nat     = var.enable_nat
  ssh_user       = var.ssh_user
  ssh_public_key = var.ssh_public_key
  preemptible    = var.preemptible
}
