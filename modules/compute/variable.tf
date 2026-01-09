variable "subnet_id_app" {}
variable "subnet_id_db" {}
variable "subnet_id_bastion" {}

variable "app_sg_id" {}
variable "db_sg_id" {}
variable "bastion_sg_id" {}

variable "ami_id_app" {}
variable "ami_id_db" {}
variable "ami_id_bastion" {}

variable "instance_type_app" {}
variable "instance_type_db" {}
variable "instance_type_bastion" {}

variable "key_pair_name" {}
variable "key_pair_name_bastion" {}
variable "iam_instance_profile" {}
