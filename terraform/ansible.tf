resource "local_file" "ansible_inventory" {
  depends_on = [
    yandex_compute_instance.web,
    yandex_compute_instance.storage,
    yandex_compute_instance.databases
  ]
  filename = "./inventory_test"

  content = templatefile("${path.module}/hosts.tftpl", {
    webservers = yandex_compute_instance.web
    databases  = yandex_compute_instance.databases
    storage    = [yandex_compute_instance.storage] 
  })
}