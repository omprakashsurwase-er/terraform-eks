variable "region" {
  default = "ap-south-1"
}

variable "cluster_name" {
  default = "om-eks-cluster"
}

variable "cluster_version" {
  default = "1.30"
}

variable "vpc_id" {}

variable "private_subnet_ids" {
  type = list(string)
}
