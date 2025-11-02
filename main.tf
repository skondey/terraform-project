module "vpc" {
  source = "./modules/vpc"
  cidr_block = "10.0.0.0/16"
}

module "s3" {
  source = "./modules/s3"
  bucket_name = "my-bucket-sk20"
}

module "ec2" {
  source          = "./modules/ec2"
  instance_type   = var.instance_type
  subnet_id       = module.vpc.subnet_id
  vpc_security_group_id = module.vpc.security_group_id
}

module "cloudwatch" {
  source          = "./modules/cloudwatch"
  instance_id     = module.ec2.instance_id
}
