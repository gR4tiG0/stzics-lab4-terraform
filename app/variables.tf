variable "app_name" {
  type    = string
  default = "lab4-shop"
}

variable "app_url" {
  type    = string
  default = "http://localhost:3000"
}

variable "id_token_lifetime" {
  type    = number
  default = 3600
}

variable "api_token_lifetime" {
  type    = number
  default = 7200
}
