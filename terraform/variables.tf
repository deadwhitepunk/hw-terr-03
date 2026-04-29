###cloud vars
variable "token" {
  type        = string
  description = "OAuth-token; https://cloud.yandex.ru/docs/iam/concepts/authorization/oauth-token"
}

variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}
variable "default_cidr" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_name" {
  type        = string
  description = "VPC network&subnet name"
}

variable "metadata" {
  type = map(object({
    serial-port-enable = number
    ssh-keys = string
  }))
}

variable "resources" {
  type = map(object({
    cores = number
    memory = number
    core_fraction = number
  }))
}

variable "disk_size" {
  type = number
  description = "Size disk in GB"
}

variable "OSName" {
  type        = string
  description = "Distr OS"
}

variable "nat" {
  type        = bool
  description = "NAT"
}

variable "preemptible" {
  type        = bool
  description = "Preemptible"
}

variable "platform_id" {
  type        = string
  description = "Platform ID"
}

variable "each_vm" {
  type = list(object({  
  vm_name=string
  cpu=number 
  ram=number
  disk_volume=number
  platform_id=string
  core_fraction=number
  nat=bool
  preemptible=bool
   }))
}