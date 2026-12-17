# -------------------------------------------------------------------------------------
#
# Copyright (c) 2026, WSO2 LLC. (http://www.wso2.com). All Rights Reserved.
#
# This software is the property of WSO2 LLC. and its suppliers, if any.
# Dissemination of any information or reproduction of any material contained
# herein in any form is strictly forbidden, unless permitted by WSO2 expressly.
# You may not alter or remove any copyright or other notice from copies of this content.
#
# --------------------------------------------------------------------------------------

# AKS cluster for BYO CNI + workload identity. AKS-Generic hardcodes identity =
# SystemAssigned + network_plugin = "azure" + composite subnet + file-based SSH
# — all incompatible with this pattern.

resource "azurerm_kubernetes_cluster" "cluster" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  node_resource_group = var.node_resource_group
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version
  sku_tier            = var.sku_tier
  tags                = var.tags

  private_cluster_enabled = var.private_cluster_enabled
  private_dns_zone_id     = var.private_dns_zone_id
  local_account_disabled  = var.local_account_disabled

  oidc_issuer_enabled       = var.oidc_issuer_enabled
  workload_identity_enabled = var.workload_identity_enabled

  identity {
    type         = "UserAssigned"
    identity_ids = var.user_assigned_identity_ids
  }

  default_node_pool {
    name                          = var.default_node_pool.name
    vm_size                       = var.default_node_pool.vm_size
    node_count                    = var.default_node_pool.node_count
    vnet_subnet_id                = var.default_node_pool.vnet_subnet_id
    orchestrator_version          = coalesce(var.default_node_pool.orchestrator_version, var.kubernetes_version)
    zones                         = var.default_node_pool.zones
    only_critical_addons_enabled  = var.default_node_pool.only_critical_addons_enabled
    temporary_name_for_rotation   = var.default_node_pool.temporary_name_for_rotation
    capacity_reservation_group_id = var.default_node_pool.capacity_reservation_group_id

    upgrade_settings {
      max_surge = var.default_node_pool.max_surge
    }
  }

  network_profile {
    network_plugin      = var.network_plugin
    load_balancer_sku   = var.load_balancer_sku
    outbound_type       = var.outbound_type
    network_plugin_mode = var.network_plugin == "none" ? null : "overlay"
    network_policy      = var.network_plugin == "none" ? null : var.network_policy
    pod_cidr            = var.network_plugin == "none" ? null : var.pod_cidr
    service_cidr        = var.service_cidr
    dns_service_ip      = var.dns_service_ip
  }

  azure_active_directory_role_based_access_control {
    azure_rbac_enabled     = var.azure_rbac_enabled
    tenant_id              = var.tenant_id
    admin_group_object_ids = var.admin_group_object_ids
  }

  # Required on azurerm >= 5.x. "Manual" preserves classic behaviour (no
  # node auto-provisioning). On 4.x this block is silently ignored.
  node_provisioning_profile {
    mode = "Manual"
  }

  timeouts {
    create = var.timeout_create
    update = var.timeout_update
    delete = var.timeout_delete
  }
}
