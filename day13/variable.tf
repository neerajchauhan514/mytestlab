variable "vm_name" {
    type = set(string)
    description = "define vm name"
    default = ["vm001"]  
}

variable "vm" {
    type = number
  default = 5
}