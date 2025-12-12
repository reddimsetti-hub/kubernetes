resource "azurerm_resource_group" "example" {
  name     = var.rg_name  
  location = var.rg_loc
}

resource "azurerm_kubernetes_cluster" "example" {
  name                = var.clusrer_name
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  dns_prefix          = var.clusrer_name
  node_resource_group = var.node_resource_group
  #kubernetes_version = "1.26.3"
 
  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = var.vm_size
    enable_auto_scaling = false
  }

  identity {
    type = "SystemAssigned"
  }
  network_profile {
        load_balancer_sku = "standard"
      network_plugin    = "kubenet" # azure (CNI)
  }

}
resource "azurerm_role_assignment" "role_acrpull" {
  scope                            = azurerm_container_registry.acr.id
  role_definition_name             = "AcrPull"
  principal_id                     = azurerm_kubernetes_cluster.example.kubelet_identity.0.object_id
  skip_service_principal_aad_check = true
}
resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.example.name
  location            = var.location
  sku                 = "Standard"
  admin_enabled       = false
}