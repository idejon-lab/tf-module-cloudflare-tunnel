variable "account_id" { type = string }
module "example" {
  source     = "../"
  name       = "example-alz-tunnel"
  account_id = var.account_id
}
