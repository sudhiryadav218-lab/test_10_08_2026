module "resource_groups" {
  source = "./modules/resource_groups"
  rgs    = var.rgs
}
variable "rgs" {}

