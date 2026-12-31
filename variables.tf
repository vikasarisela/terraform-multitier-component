variable "ami_id" {
    type = string
  default = "ami-0055977a6e828a4f4"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "project" {
  type = string
  default = "roboshop"
}

variable "environment" {
  type = string
  default = "dev"
}

variable "domain_name" {
  type = string
  default = "devopslearning.fun"
}

variable "rule_priority" {
  type = number
}

variable "component" {
  type = string
}
variable "zone_id" {
  type = string
  default = "Z014834733LO08D12AXOV"
}