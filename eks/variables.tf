variable "aws_region" {
  type    = string
  default = "eu-north-1"
}

variable "cluster_name" {
  type    = string
  default = "alesya-eks-cluster"
}

variable "cluster_version" {
  type    = string
  default = "1.30"
}
