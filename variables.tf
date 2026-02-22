variable "region-1" {
  type = string
  default = "us-east-1"
}
variable "ami-type" {
  type = string
}
variable "instance-type" {
  type = string
  default = "t3.micro"
}
variable "client-name" {
  default = "terro-default"
}
variable "managed-by" {
  default = "terro-rishi"
}