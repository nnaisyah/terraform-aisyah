module "network" {
  source = "../../modules/network"

  # VPC
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name

  internet_gateway_name = var.internet_gateway_name

  # Public Subnets
  public_subnet_cidr_a = var.public_subnet_cidr_a
  public_subnet_cidr_b = var.public_subnet_cidr_b
  public_subnet_name_a = var.public_subnet_name_a
  public_subnet_name_b = var.public_subnet_name_b

  # Private App Subnets
  private_app_subnet_cidr_a = var.private_app_subnet_cidr_a
  private_app_subnet_cidr_b = var.private_app_subnet_cidr_b
  private_app_subnet_name_a = var.private_app_subnet_name_a
  private_app_subnet_name_b = var.private_app_subnet_name_b

  # Private DB Subnets
  private_db_subnet_cidr_a = var.private_db_subnet_cidr_a
  private_db_subnet_cidr_b = var.private_db_subnet_cidr_b
  private_db_subnet_name_a = var.private_db_subnet_name_a
  private_db_subnet_name_b = var.private_db_subnet_name_b

  # Availability Zones
  availability_zone_a = var.availability_zone_a
  availability_zone_b = var.availability_zone_b
}


module "security" {
  source = "../../modules/security"
  vpc_id = module.network.vpc_id
}

module "compute" {
  source        = "../../modules/compute"
  app_sg_id     = module.security.app_sg_id
  db_sg_id      = module.security.db_sg_id
  bastion_sg_id = module.security.bastion_sg_id

  subnet_id_app     = module.network.private_app_subnet_id_a
  subnet_id_db      = module.network.private_db_subnet_id_a
  subnet_id_bastion = module.network.public_subnet_id_a

  ami_id_app     = var.ami_id_app
  ami_id_db      = var.ami_id_db
  ami_id_bastion = var.ami_id_bastion

  instance_type_app     = var.instance_type_app
  instance_type_db      = var.instance_type_db
  instance_type_bastion = var.instance_type_bastion

  key_pair_name         = var.key_pair_name
  key_pair_name_bastion = var.key_pair_name_bastion
  iam_instance_profile  = var.iam_instance_profile
}

module "alb" {
  source = "../../modules/alb"

  vpc_id          = module.network.vpc_id
  alb_sg_id       = module.security.alb_sg_id
  subnet_ids      = module.network.public_subnet_ids
  certificate_arn = var.certificate_arn
  target_id       = module.compute.app_instance_id
  web_acl_arn     = module.security.web_acl_arn
}






# WAF is part of security module, no separate module needed
# Remove module "waf" block entirely

module "monitoring" {
  source          = "../../modules/monitoring"
  app_instance_id = module.compute.app_instance_id
  alb_arn_suffix  = module.alb.alb_arn_suffix
  alarm_email     = var.alarm_email
}



module "backup" {
  source = "../../modules/backup"

  app_instance_arn  = module.compute.app_instance_arn
  db_instance_arn   = module.compute.db_instance_arn
  backup_vault_name = var.backup_vault_name
  backup_plan_name  = var.backup_plan_name
}


