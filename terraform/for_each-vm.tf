locals {
  vms = {
    for vm in var.each_vm : vm.vm_name => vm
  }

  ssh-keys = "ubuntu:${file("~/.ssh/id_ed25519.pub")}"
}

resource "yandex_compute_instance" "databases" {
depends_on = [ yandex_compute_instance.web ]

  for_each = local.vms
  name        = each.value.vm_name
  platform_id = each.value.platform_id

  resources {
    cores         = each.value.cpu
    memory        = each.value.ram
    core_fraction = each.value.core_fraction
  }
  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      size     = each.value.disk_volume
    }
  }
  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = each.value.nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }

  scheduling_policy { preemptible = each.value.preemptible }

  metadata = {
    ssh-keys = local.ssh-keys
  }
  
}