resource "yandex_compute_disk" "storage_disks" {
  count = 3
  name = format("disk-%d", count.index + 1)
  size = var.disk_size
  zone = var.default_zone
}

resource "yandex_compute_instance" "storage" {
  name        = "storage"
  hostname    = "storage"
  description = "storage"
  zone        = var.default_zone
  platform_id = var.platform_id

  resources {
    cores         = var.resources["all"].cores
    core_fraction = var.resources["all"].core_fraction
    memory        = var.resources["all"].memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = var.nat
    security_group_ids = [yandex_vpc_security_group.example.id]
  }
  
  scheduling_policy { preemptible = var.preemptible }

  metadata = {
    serial-port-enable = var.metadata["all"].serial-port-enable
    ssh-keys           = var.metadata["all"].ssh-keys
  }
  
  dynamic "secondary_disk" {
    for_each = yandex_compute_disk.storage_disks
    content {
      disk_id = secondary_disk.value.id
    }
  }
}