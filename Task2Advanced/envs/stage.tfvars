vm_name       = "future20-ci-stage"
hostname      = "future20-ci-stage"
zone          = "ru-central1-b"
cores         = 2
memory        = 4
core_fraction = 50

boot_disk_type = "network-ssd"
boot_disk_size = 30

attached_disk_type        = "network-ssd"
attached_disk_size        = 50
attached_disk_auto_delete = true

enable_nat  = false
preemptible = false
