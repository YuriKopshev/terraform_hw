locals {
  # VM имена с интерполяцией vpc_name + vm_name
  vm_web_full_name = "${var.vpc_name}-${var.vm_web_name}"
  vm_db_full_name  = "${var.vpc_name}-${var.vm_db_name}"
  
  # Дополнительная интерполяция для уникальности
  vm_web_complete = "${local.vm_web_full_name}-${var.vm_web_zone}"
  vm_db_complete  = "${local.vm_db_full_name}-${var.vm_db_zone}"

   vms_ssh_keys = "ubuntu:${var.vms_ssh_root_key}"

   
}
