resource "vcfa_supervisor_namespace" "supervisor_namespace" {
  name_prefix  = var.name
  project_name = "default-project"
  class_name   = "small"
  description  = "Supervisor Namespace with prefix [lab] created by Terraform"
  region_name  = var.region_name
  vpc_name     = var.vpc_name

  storage_classes_initial_class_config_overrides {
    limit = "102400Mi"
    name  = "storagepolicy-supervisor"
  }

  zones_initial_class_config_overrides {
    cpu_limit          = "100M"
    cpu_reservation    = "0M"
    memory_limit       = "300Mi"
    memory_reservation = "0Mi"
    name               = var.zone_name
  }
}