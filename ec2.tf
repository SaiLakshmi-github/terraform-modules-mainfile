module "dev_compute_1" {
source  = "app.terraform.io/sai_terraform_devsecops/terraform-modules-compute/git"
  version = "1.0.0"
  environment = module.dev_vpc_1.environment
  amis = {
  "us-east-1" = "ami-0f8a61b66d1accaee"
  "us-east-2" = "ami-0ea1cddefe0c4aed5"
  }
  aws_region           = var.aws_region
  instance_type        = "t2.nano"
  key_name             = "devsecops"
  iam_instance_profile = module.dev_iam_1.instprofile
  public_subnets       = module.dev_vpc_1.public_subnets_id
  private_subnets      = module.dev_vpc_1.private_subnets_id
  sg_id                = module.dev_sg_1.sg_id
  vpc_name             = module.dev_vpc_1.vpc_name
  elb_listener         = module.dev_elb_1.elb_listner
  elb_listener_public  = module.dev_elb_1_public.elb_listner
}

module "dev_elb_1" {
  source  = "app.terraform.io/sai_terraform_devsecops/terraform-modules-elb/git"
  version = "1.0.0"
  environment     = module.dev_vpc_1.environment
  nlbname         = "dev-nlb"
  subnets         = module.dev_vpc_1.public_subnets_id
  tgname          = "dev-nlb-tg"
  vpc_id          = module.dev_vpc_1.vpc_id
  private_servers = module.dev_compute_1.private_servers
}

module "dev_elb_1_public" {
  source  = "app.terraform.io/sai_terraform_devsecops/terraform-modules-elb/git"
  version = "1.0.0"
  environment     = module.dev_vpc_1.environment
  nlbname         = "dev-nlb-public"
  subnets         = module.dev_vpc_1.public_subnets_id
  tgname          = "dev-nlb-tg-public"
  vpc_id          = module.dev_vpc_1.vpc_id
  private_servers = module.dev_compute_1.public_servers
}

module "dev_iam_1" {
  source  = "app.terraform.io/sai_terraform_devsecops/terraform-modules-iam/git"
  version = "1.0.0"
  environment         = module.dev_vpc_1.environment
  rolename            = "SaiTMRole"
  instanceprofilename = "SaiTMinstprofile"
}