metadata = {
  "all" = {
    serial-port-enable = 1
    ssh-keys = "ubuntu:ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG6xz86a/cvWkkIkvWlzLzBEZQUhkPy2zlgf1hW8aLyk"
  }
}

resources = {
  "all" = {
    cores = 2
    memory = 2
    core_fraction = 5
  }
}

OSName = "ubuntu-2004-lts"
nat = false
preemptible = true
platform_id = "standard-v2"
vpc_name = "develop"
disk_size = 1

each_vm = [
  {
    vm_name     = "main"
    cpu         = 4
    ram         = 8
    disk_volume = 50
    platform_id = "standard-v2"
    core_fraction = 5
    nat = false
    preemptible = true
  },
  {
    vm_name     = "replica"
    cpu         = 2
    ram         = 4
    disk_volume = 30
    platform_id = "standard-v2"
    core_fraction = 20
    nat = false
    preemptible = true
  }
]