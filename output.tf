
// isme hum sari imp info user ko dikhayng jo need hai 

output "vpc" {
    value = aws_vpc.my-vpc.id
}

locals {
    public_subnet_op = {
        for key ,value in local.public_value : key => {
            subnet_id  = aws_subnet.name[key].id
            az = aws_subnet.name[key].availability_zone
        }
    }
    private_subnet_op = {
        for key ,value in local.private_value : key => {
            subnet_id  = aws_subnet.name[key].id
            az = aws_subnet.name[key].availability_zone
        }
    }
}
output "public-ip" {
   
  value =  local.public_subnet_op
}
output "privatge-ip" {
   
  value =  local.private_subnet_op
}