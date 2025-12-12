variable "clusrer_name" {
  
  default = "example-aks1-srini091980"
  type = string
}
variable "rg_name" {
  
  default = "example-aks1"
  type = string
}
variable "rg_loc" {
  
  default = "West Europe"
  type = string
}
variable "dns_prefix" {
  
  default = "dns_prefix"
  type = string
}
variable "vm_size" {
  
  default = "Standard_D2_v2"
  type = string
}
variable "node_resource_group" {
  
  default = "aks_terraform_resources_rg"
  type = string
}
variable "acr_name" {
  
  default = "aks_terraform_resources_rg"
  type = string
}
variable "location" {
  
  default = "aks_terraform_resources_rg"
  type = string
}
