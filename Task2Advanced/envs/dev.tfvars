vm_name       = "future20-ci-dev"
hostname      = "future20-ci-dev"
zone          = "ru-central1-a"
cores         = 2
memory        = 2
core_fraction = 20

boot_disk_type = "network-hdd"
boot_disk_size = 20

attached_disk_type        = "network-hdd"
attached_disk_size        = 20
attached_disk_auto_delete = true

enable_nat  = true
preemptible = true
