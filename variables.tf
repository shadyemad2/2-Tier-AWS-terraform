#vpc
variable "vpc_name" {}
variable "private_subnet_name_1" {}
variable "private_subnet_name_2" {}
variable "public_subnet_name_1" {}
variable "public_subnet_name_2" {}



# SECURITY GROUP
variable "alb-sg-name" {}
variable "web-sg-name" {}
variable "db-sg-name" {}

  
# RDS
variable "db_subnet_group_name" {}
variable "rds_username" {}
variable "rds_pwd" {}
variable "db_name" {}
variable "rds_name"{}

# ALB
variable "tg_name" {}
variable "alb_name" {}


# AUTOSCALING
variable "Launch_template_name" {}
variable "asg_name" {}
variable "key_name" {
  
}


# WAF
variable "web_acl_name" {}












# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}
# variable "" {}