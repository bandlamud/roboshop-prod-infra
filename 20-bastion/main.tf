resource "aws_instance" "bastion" {
  ami           = local.ami
  instance_type = "t3.micro"
  vpc_security_group_ids = [local.bastion_sg_id]
  subnet_id = local.public_subnet_id

  tags = merge(
    local.coman_tags,
    {
      Name = "${local.comman_name_suffix}-bastion"
    }
  )
}