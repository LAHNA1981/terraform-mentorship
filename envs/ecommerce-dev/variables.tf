variable "environment" {
    type = string
    default = "ecommerce-dev"
    }
variable "project"     {
    type = string
    default = "terraform-mentorship"
    }
variable "region"      {
    type = string
    default = "eu-west-3"
    }
variable "domain"      {
    type = string
    default = "tamda.cloud"
    }
variable "db_password" {
    type = string
    sensitive = true
    }
