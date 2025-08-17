module "vpc" {
  source = "./modules/vpc"
  vpc_name = var.vpc_name
  vpc_cidr = "10.0.0.0/16"
  igw_name = "Two-Tier-Interet-Gateway"
  public_cidr1 = "10.0.1.0/24"
  public_cidr2 = "10.0.2.0/24"
  private_cidr1 = "10.0.3.0/24"
  private_cidr2 = "10.0.4.0/24"
  public_subnet_name_1 = var.private_subnet_name_1
  public_subnet_name_2 = var.private_subnet_name_2
  private_subnet_name_1 = var.private_subnet_name_1
  private_subnet_name_2 = var.private_subnet_name_2
  eip_name1 = "Two-Tier-Elastic-IP1"
  eip_name2 = "Two-Tier-Elastic-IP2"
  ngw_name1 = "Two-Tier-NAT1"
  ngw_name2 = "Two-Tier-NAT2"
  public_rt_name1 = "Two-Tier-Public-Route-table1"
  public_rt_name2 ="Two-Tier-Public-Route-table2"
  private_rt_name1 = "Two-Tier-Private-Route-table1"
  private_rt_name2 = "Two-Tier-Private-Route-table2"
}

module "sg" {
  source = "./modules/sg"
  vpc-name = var.vpc_name
  vpc_id = module.vpc.vpc_id
  alb-sg-name = var.alb-sg-name
  web-sg-name = var.web-sg-name
  db-sg-name = var.db-sg-name
}

module "RDS" {
  source = "./modules/rds"
  private_subnet_name1 = var.private_subnet_name_1
  private_subnet_name2 = var.private_subnet_name_2
  db_sg_name = var.db-sg-name
  rds_username = var.rds_username
  rds_pwd = var.rds_pwd
  db_name = var.db_name
  private_subnet_1_id = module.vpc.private_subnet_1_id
  private_subnet_2_id = module.vpc.private_subnet_2_id
  db_subnet_group_name = var.db_subnet_group_name
  database_sg_id = module.sg.database_sg_id
  rds_name = var.rds_name
}

module "alb" {
  source = "./modules/alb"
  public-subnet-name1 = var.public_subnet_name_1
  public-subnet-name2 = var.public_subnet_name_2
  public_subnet_1_id = module.vpc.public_subnet_1_id
  public_subnet_2_id = module.vpc.public_subnet_2_id
  web-alb-sg-name = var.web-sg-name
  vpc-name = var.vpc_name
  alb-name = var.alb_name
  tg-name = var.tg_name
  vpc_id = module.vpc.vpc_id
  alb_sg_id = module.sg.alb_sg_id
}

module "autoscaling" {
  source = "./modules/autoscaling"
  launch-template-name = var.Launch_template_name
  web-sg-name = var.web-sg-name
  public-subnet-name1 = var.public_subnet_name_1
  public-subnet-name2 = var.public_subnet_name_2
  public_subnet_1_id = module.vpc.public_subnet_1_id
  public_subnet_2_id = module.vpc.public_subnet_2_id
  sg_web_id = module.sg.web_tier_sg_id
  alb_tg_arn = module.alb.alb_tg_arn
  tg-name = var.tg_name
  asg-name = var.asg_name
  key_name = var.key_name
}

module "WAF" {
  source = "./modules/waf"
  web_acl_name = var.web_acl_name
}





