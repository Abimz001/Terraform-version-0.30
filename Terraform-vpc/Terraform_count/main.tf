resource "aws_instance" "web_server" {
    count = length(var.ec2_name_tag)
    ami = var.ami_id[count.index]
    instance_type = var.instance_type[count.index]
    tags = {
        Name = var.ec2_name_tag[count.index]
    }
  
}