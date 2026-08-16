vm_name       = "future20-ci-prod"
hostname      = "future20-ci-prod"
zone          = "ru-central1-d"
cores         = 4
memory        = 8
core_fraction = 100

boot_disk_type = "network-ssd"
boot_disk_size = 50

attached_disk_type        = "network-ssd"
attached_disk_size        = 100
attached_disk_auto_delete = false

enable_nat  = false
preemptible = false
