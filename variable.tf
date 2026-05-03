
variable "cidr_config" {

  description = "enter the detail for cidr and name for your vpc "
  type = object({
    cidr_block = string
    name = string
  })
  
}

variable "subnet_config" {

  #  simple format ->  { subnet1 {cidr , azn } , subnet2{cidr , availabeZone} .. } 
description = "this is for subnet config "
  type = map(object({
    cidr_block = string
    zone =string 
    public = optional(bool , false) // simple agar me bool use kiya khali toh user ko deni hogi , if we use optional toh we can define type with default value user ne koi value define nhi kiya toh default le lega

  }))
  
  validation {
    condition = alltrue( [for config in var.subnet_config :  
    can(cidrnetmask(config.cidr_block))
    ] )
    error_message = "Invalid CIDR Form  in subnet_config "
  }
}