###cloud vars


variable "cloud_id" {
  type        = string
  description = "b1gusqav4did0h05n4dn"
}

variable "folder_id" {
  type        = string
  description = "b1gg6es4g1ca783mhsk4"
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
  default     = "develop"
  description = "VPC network & subnet name"
}


###ssh vars

variable "vms_ssh_root_key" {
  type        = string
  default     = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBOy7qsoTojPAztZfNMer2CSn0FwAswJFjTWapwHHX5U terraform hw"
  description = "ssh-keygen -t ed25519"
}





