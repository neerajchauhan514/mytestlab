locals {
  vm_name = [for i in range (var.vm) : format("vm-%03d", i + 1)]
}