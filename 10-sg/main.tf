# /* module "catalogue_sg" {
#   source = "terraform-aws-modules/security-group/aws"

#   name        = "${local.comman_name_suffix}-catalogue"
#   use_name_prefix = false
#   description = "Security group for catalogue with custom ports open within VPC, ingress ports"
#   vpc_id      = data.aws_ssm_parameter.vpc_id.value


# } */

module "sg" {
  count = length(var.sg_name)
  source = "git::https://github.com/bandlamud/aws-sg.git?ref=main" 
  project_name = var.project_name
  environment = var.environment
  sg_name = var.sg_name[count.index]
  description_name = "created for ${var.sg_name[count.index]}"
  vpc_id = local.vpc_id
  
  
  
  
}






