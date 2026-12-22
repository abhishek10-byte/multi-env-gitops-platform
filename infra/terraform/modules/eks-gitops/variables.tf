variable "cluster_name" { type = string }
variable "environment" { type = string }
variable "cluster_version" {
  type    = string
  default = "1.37"
}
variable "vpc_cidr" { type = string }
variable "azs" { type = list(string) }
variable "private_subnets" { type = list(string) }
variable "public_subnets" { type = list(string) }
variable "desired_nodes" {
  type    = number
  default = 2
}
variable "tags" {
  type    = map(string)
  default = {}
}
