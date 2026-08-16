cloud_id  = "replace-with-cloud-id"
folder_id = "replace-with-prod-folder-id"

vm_name       = "future20-prod-vm"
hostname      = "future20-prod"
zone          = "ru-central1-d"
cores         = 4
memory        = 8
core_fraction = 100

boot_disk = {
  image_id = "replace-with-ubuntu-image-id"
  type     = "network-ssd"
  size     = 50
}

attached_disk = {
  type        = "network-ssd"
  size        = 100
  device_name = "data"
  auto_delete = false
}

subnet_id      = "replace-with-prod-subnet-id"
enable_nat     = false
ssh_user       = "ubuntu"
ssh_public_key = "replace-with-public-ssh-key"
preemptible    = false
