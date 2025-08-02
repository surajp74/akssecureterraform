variable "resource_group_name" { default = "rg-aks-secure-test" }
variable "location" { default = "centralindia" }
variable "aks_cluster_name" { default = "aks-demo-cluster" }
variable "key_vault_name" { default = "kv-demo-aks" }
variable "node_count" { default = 1 }
variable "vm_name" { default = "terraform-vm" }
variable "admin_username" { default = "azureuser" }
variable "admin_password" {
  description = "Password must meet Azure complexity requirements"
}

