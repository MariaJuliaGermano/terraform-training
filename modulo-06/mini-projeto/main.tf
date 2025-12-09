# ============================================
# MÓDULO: CONFIG
# ============================================
module "config" {
  source = "./modules/config"
  
  nome     = var.app_name
  ambiente = var.environment
  versao   = var.app_version
  diretorio = "${local.app_id}/config"
}

# ============================================
# MÓDULO: APP
# ============================================
module "app" {
  source = "./modules/app"
  
  nome     = var.app_name
  ambiente = var.environment
  porta    = var.app_port
  ativo    = var.app_active
  diretorio = "${local.app_id}/app"
  
  depends_on = [module.config]
}

# ============================================
# MÓDULO: DOCS
# ============================================
module "docs" {
  source = "./modules/docs"
  
  nome      = var.app_name
  ambiente  = var.environment
  versao    = var.app_version
  diretorio = "${local.app_id}/docs"
  estrutura = local.estrutura
  notas     = "Projeto criado com Terraform seguindo boas práticas."
  
  depends_on = [
    module.config,
    module.app
  ]
}

