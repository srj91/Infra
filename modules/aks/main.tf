locals {
  aks_name = "aks-${var.tenant}-${var.environment}"
  dns_prefix = "aks-${var.tenant}-${var.environment}"
}

resource "azurerm_kubernetes_cluster" "aks" {
    depends_on = [module.rg, module.network]
    name = local.aks_name
    location = var.location
    resource_group_name = azurerm_resource_group.rg.name
    dns_prefix = local.dns_prefix
    
    default_node_pool {
        name = "znode10upl"
        node_count = 1
        vm_size = var.system_node_size
        vnet_subnet_id = module.network.subnet_id
        max_pods = 30
        os_disk_size_gb = 256
        type = "VirtualMachineScaleSets"
        auto_scaling_enabled = var.auto_scaling_enabled
        min_count = 1
        #mode = "system"
    }

    identity {
        type = "SystemAssigned"
    }

    network_profile {
        network_plugin = "azure"
        network_policy = "calico"
        load_balancer_sku = "standard"
        dns_service_ip = "10.0.0.10"
        service_cidr = "10.0.0.0/16"
        pod_cidr = null
        outbound_type = "loadBalancer"
    }
    
    tags = merge(
    var.global_tags,
    {
      environment = var.environment
      tenant      = var.tenant
    }
  )

  lifecycle {
    prevent_destroy = true
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "userpool" {
    depends_on = [azurerm_kubernetes_cluster.aks]
    name                = "znode10upl"
    kubernetes_cluster_id = azurerm_kubernetes_cluster.aks.id
    vm_size             = var.user_node_size
    node_count          = 1
    vnet_subnet_id      = module.network.subnet_id
    max_pods            = 30
    os_disk_size_gb     = 256
    type                = "VirtualMachineScaleSets"
    mode                = "User"
    auto_scaling_enabled = true
    min_count           = 1
    max_count           = 3
}

# Outputs
output "aks_id"            { value = azurerm_kubernetes_cluster.aks.id }
output "aks_name"          { value = azurerm_kubernetes_cluster.aks.name }
output "kubelet_object_id" { value = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id }
