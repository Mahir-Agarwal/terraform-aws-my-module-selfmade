

resource "aws_vpc" "my-vpc" {
    cidr_block = var.cidr_config.cidr_block
    tags = {
        Name = var.cidr_config.name 
    }
}

resource "aws_subnet" "name" {
  vpc_id = aws_vpc.my-vpc.id
  for_each = var.subnet_config

#   availability_zone = var.subnet_config[*].zone
  availability_zone = each.value.zone

#   cidr_block =  var.subnet_config[*].cidr_block
  cidr_block = each.value.cidr_block

    tags = {
      Name = each.key
    }

}

// we are using local to access kitne public subnet hai ?!
locals {
    
  public_value = { 
    for key , value in var.subnet_config : key => value if value.public
  }
  private_value = { 
    for key , value in var.subnet_config : key => value if !value.public
  }
}

// humko ye gateway jabhi bana hai agar we have atleast of one public subnet , for that we can use count logic 
resource "aws_internet_gateway" "main" {
  count =  length(local.public_value) > 0 ? 1 : 0 
  vpc_id = aws_vpc.my-vpc.id
  tags = {
    Name = "My-igw"
  }
}

resource "aws_route_table" "my-table" {
    count =  length(local.public_value) > 0 ? 1 : 0 
    vpc_id = aws_vpc.my-vpc.id
    route  {
       gateway_id = aws_internet_gateway.main[0].id // agar hum kabhi bhi count use karte hai toh vo list ban jati hai chiye ek he ho usme toh isliye we use []
       cidr_block =  "0.0.0.0/0" 
    }
  
}


resource "aws_route_table_association" "my-route-table-ass" {

   for_each = local.public_value // public_subnet ={} -> is format me hoga 

   route_table_id =  aws_route_table.my-table[0].id
   subnet_id =  aws_subnet.name[each.key].id
}

output "all-pulic-stuff" {
  value = local.public_value
}
