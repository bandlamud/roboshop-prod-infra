locals {
  ami = data.aws_ami.joindevops.id
  bastion_sg_id = data.aws_ssm_parameter.bastion_sg_id.value
  public_subnet_id = split(",",data.aws_ssm_parameter.public_subnet_ids.value)[0]
  coman_tags = {
    Name = var.project_name
    Environment = var.environment
    Terraform = true
  }
  comman_name_suffix = "${var.project_name}-${var.environment}"
}