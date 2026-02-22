# resource "aws_instance" "ec2-1" {
#   ami = var.ami-type
#   instance_type = "t3.micro"
#   subnet_id = "subnet-0e79b9ee3444174f7"
#   vpc_security_group_ids = ["sg-0098a42ce6f59e8d6"]
#   associate_public_ip_address = "true"
#   key_name   = "first_pub_ub_24"
#   tags = {
#     Name = "terro-ec2-1"
#   }
# }
# output "pub-ip" {
#   value = aws_instance.ec2-1.public_ip
# }