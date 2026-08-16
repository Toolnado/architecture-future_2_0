cloud_id  = "replace-with-cloud-id"
folder_id = "replace-with-stage-folder-id"

vm_name       = "future20-stage-vm"
hostname      = "future20-stage"
zone          = "ru-central1-b"
cores         = 2
memory        = 4
core_fraction = 50

boot_disk = {
  image_id = "replace-with-ubuntu-image-id"
  type     = "network-ssd"
  size     = 30
}

attached_disk = {
  type        = "network-ssd"
  size        = 50
  device_name = "data"
  auto_delete = true
}

subnet_id      = "replace-with-stage-subnet-id"
enable_nat     = true
ssh_user       = "ubuntu"
ssh_public_key = "replace-with-public-ssh-key"
preemptible    = false
