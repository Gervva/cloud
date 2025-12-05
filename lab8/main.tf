module "network" {
  source        = "./modules/network"
  environment   = var.environment
  network_cidr  = var.network_cidr
  default_zone  = var.default_zone
}

module "iam" {
  source                = "./modules/iam"
  environment           = var.environment
  service_account_name  = var.service_account_name
  folder_id             = var.folder_id

  depends_on = [module.network] 
}

module "storage" {
  source               = "./modules/storage"
  environment          = var.environment
  bucket_name          = var.bucket_name
  service_account_id   = module.iam.service_account_id

  depends_on = [module.iam]
}

module "database" {
  source          = "./modules/database"
  environment     = var.environment
  network_id      = module.network.network_id
  subnet_id       = module.network.subnet_id
  db_version      = var.db_version
  db_disk_size    = var.db_disk_size
  db_user         = var.db_user
  db_password     = var.db_password
  folder_id       = var.folder_id

  depends_on = [module.network, module.iam]
}

module "compute" {
  source             = "./modules/compute"
  environment        = var.environment
  subnet_id          = module.network.subnet_id
  vm_cores           = var.vm_cores
  vm_memory          = var.vm_memory
  vm_image_id        = var.vm_image_id
  service_account_id = module.iam.service_account_id
  db_host            = module.database.db_host
  db_port            = module.database.db_port
  db_name            = module.database.db_name
  db_user            = var.db_user
  db_password        = var.db_password
  bucket_name        = var.bucket_name

  depends_on = [module.database, module.storage]
}
