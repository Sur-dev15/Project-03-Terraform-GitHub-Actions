
module "networking" {
  source = "./modules/networking"

  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
}

module "compute" {
  source = "./modules/compute"

  environment       = var.environment
  instance_type     = var.instance_type
  ami_id            = var.ami_id
  subnet_id         = module.networking.public_subnet_ids[0]
  security_group_id = module.networking.security_group_id
}
