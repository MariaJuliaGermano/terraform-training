locals {
  timestamp = timestamp()
  
  configs = {
    dev = {
      debug = true
      log_level = "DEBUG"
    }
    staging = {
      debug = false
      log_level = "INFO"
    }
    prod = {
      debug = false
      log_level = "WARN"
    }
  }
  
  config = local.configs[var.environment]
  app_id = "${var.app_name}-${var.environment}"
}

