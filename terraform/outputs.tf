output "instances" {
  description = "name + id + fqdn of vms"
  value = concat(
    [
      for idx, vm in yandex_compute_instance.web : 
      {
        name = vm.name
        id   = vm.id
        fqdn = vm.fqdn
      }
    ],
   [
    for vm, name in yandex_compute_instance.databases : 
    {
      name = name.name
      id = name.id
      fqdn = name.fqdn
    }
   ],
   [
    {
      name = yandex_compute_instance.storage.name
      id   = yandex_compute_instance.storage.id
      fqdn = yandex_compute_instance.storage.fqdn
    }
   ]
  )
}