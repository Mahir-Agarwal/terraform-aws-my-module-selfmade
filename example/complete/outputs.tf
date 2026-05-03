
output "vpc" {
  
  value =module.my-vpc.vpc
}

output "subnet-stuff" {
  value = module.my-vpc.public-ip
}