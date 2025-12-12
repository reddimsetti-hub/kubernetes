output "aks_id" {
    value = azurerm_kubernetes_cluster.example.id
  
}
output "aks_fqdn" {
  value = azurerm_kubernetes_cluster.example.fqdn
}
output "aks_node_rg" {
  value = azurerm_kubernetes_cluster.example.node_resource_group
}