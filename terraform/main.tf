module "networking" {
  source = "./modules/networking"

  project_name = var.project_name
}

module "eks" {
  source = "./modules/eks"

  project_name       = var.project_name
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
}

module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
}

/*
module "database" {
  source = "./modules/database"

  project_name       = var.project_name
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
}
*/
