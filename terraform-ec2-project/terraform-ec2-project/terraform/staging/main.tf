module "ec2" {
  source           = "../modules/ec2"
  environment      = "staging"
  project_name     = var.project_name
  instance_type    = var.instance_type
  vpc_id           = var.vpc_id
  subnet_id        = var.subnet_id
  root_volume_size = var.root_volume_size
}
