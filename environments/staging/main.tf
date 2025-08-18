data "terraform_remote_state" "networking" {
  backend = "local"
  config = {
    path = "../../terraform.tfstate"
  }
}

data "aws_ssm_parameter" "eks_ami" {
  name = "/aws/service/eks/optimized-ami/1.31/amazon-linux-2/recommended/image_id"
}

module "eks" {
  source            = "../../modules/eks"
  cluster_name      = "staging-eks"
  cluster_version   = "1.31"
  subnet_ids        = data.terraform_remote_state.networking.outputs.public_subnet_ids
  node_ami_id       = data.aws_ssm_parameter.eks_ami.value
  node_instance_type= "t3.medium"
  node_desired_size = 3
  node_max_size     = 3
  node_min_size     = 1
  cluster_role_arn  = var.cluster_role_arn
  node_role_arn     = var.node_role_arn
}
