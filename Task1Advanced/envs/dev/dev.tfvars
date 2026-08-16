cloud_id  = "replace-with-cloud-id"
folder_id = "replace-with-dev-folder-id"

vm_name       = "future20-dev-vm"
hostname      = "future20-dev"
zone          = "ru-central1-a"
cores         = 2
memory        = 2
core_fraction = 20

boot_disk = {
  image_id = "replace-with-ubuntu-image-id"
  type     = "network-hdd"
  size     = 20
}

attached_disk = {
  type        = "network-hdd"
  size        = 20
  device_name = "data"
  auto_delete = true
}

subnet_id      = "replace-with-dev-subnet-id"
enable_nat     = true
ssh_user       = "ubuntu"
ssh_public_key = "replace-with-public-ssh-key"
preemptible    = true
