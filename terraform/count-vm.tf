data "yandex_compute_image" "ubuntu" {
  family = var.OSName
}
resource "yandex_compute_instance" "web" {
  count = 2

  name        = format("web-%d", count.index + 1)
  hostname    = format("web-%d", count.index + 1)
  description = format("web-%d", count.index + 1)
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
}