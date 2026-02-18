### VM Web vars
variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "VM Web name"
}

variable "vm_web_hostname" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "VM Web hostname"
}

variable "vm_web_platform" {
  type        = string
  default     = "standard-v3"
  description = "VM Web platform"
}

variable "vm_web_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "VM Web zone"
}

variable "vm_web_image_family" {
  type        = string
  default     = "ubuntu-2204-lts"
  description = "VM Web image family"
}

# variable "vm_web_cores" {
#   type        = number
#   default     = 2  
#   description = "VM Web CPU cores"
# }

# variable "vm_web_memory" {
#   type        = number
#   default     = 1
#   description = "VM Web memory GB"
# }

# variable "vm_web_core_fraction" {
#   type        = number
#   default     = 20
#   description = "VM Web core fraction"
# }

# variable "vm_web_disk_type" {
#   type        = string
#   default     = "network-hdd"
#   description = "VM Web disk type"
# }

# variable "vm_web_disk_size" {
#   type        = number
#   default     = 10
#   description = "VM Web disk size GB"
# }

### VM DB vars
variable "vm_db_name" {
  type    = string
  default = "netology-develop-platform-db"
  description = "VM DB name"
}

# variable "vm_db_cores" {
#   type    = number
#   default = 2
#   description = "VM DB CPU cores"
# }

# variable "vm_db_memory" {
#   type    = number
#   default = 2
#   description = "VM DB memory GB"
# }

# variable "vm_db_core_fraction" {
#   type    = number
#   default = 20
#   description = "VM DB core fraction"
# }

variable "vm_db_zone" {
  type    = string
  default = "ru-central1-b"
  description = "VM DB zone"
}

### VM Resources Map
variable "vms_resources" {
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
    disk_size     = number
    disk_type     = string
  }))
  default = {
    web = {
      cores         = 2
      memory        = 1
      core_fraction = 20
      disk_size     = 10
      disk_type     = "network-hdd"
    }
    db = {
      cores         = 2
      memory        = 2
      core_fraction = 20
      disk_size     = 10
      disk_type     = "network-hdd"
    }
  }
  description = "Resources config for all VMs"
}

### VM Metadata (общая)
variable "vms_metadata" {
  type = object({
    serial-port-enable = number
    ssh-keys           = string
  })
  description = "Common metadata for all VMs"
}