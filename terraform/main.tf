module "kms" {
  source      = "./modules/kms"
  environment = var.environment
}

module "audit" {
  source      = "./modules/audit"
  environment = var.environment
  kms_key_arn = module.kms.key_arn
}

module "monitoring" {
  source      = "./modules/monitoring"
  environment = var.environment
}
