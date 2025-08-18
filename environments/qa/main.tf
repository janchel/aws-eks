data "terraform_remote_state" "networking" {
  backend = "local"
  config = {
    path = "../../terraform.tfstate"
  }
}

module "eks" {
  source = "../../modules/eks"
  vpc_id = data.terraform_remote_state.networking.outputs.vpc_id
  subnet_ids = data.terraform_remote_state.networking.outputs.public_subnet_ids
  # ...other EKS variables...
}