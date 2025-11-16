module "vpc" {
    source = "git::https://github.com/bandlamud/balu-vpc.git?ref=main"
    cidr_block = var.cidr_block
    project_name = var.project_name
    environment = var.environment

    # Public subent
    public_subnet_cidrs = var.public_subnet_cidrs

     # Private subent
    private_subnet_cidrs = var.private_subnet_cidrs

     # Private subent
    database_subnet_cidrs = var.database_subnet_cidrs

    is_peering_required = true  
  
}