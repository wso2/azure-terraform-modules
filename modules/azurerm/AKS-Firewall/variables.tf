# -------------------------------------------------------------------------------------
#
# Copyright (c) 2023, WSO2 LLC. (http://www.wso2.com). All Rights Reserved.
#
# This software is the property of WSO2 LLC. and its suppliers, if any.
# Dissemination of any information or reproduction of any material contained
# herein in any form is strictly forbidden, unless permitted by WSO2 expressly.
# You may not alter or remove any copyright or other notice from copies of this content.
#
# --------------------------------------------------------------------------------------

variable "aks_cluster_name" {
  description = "AKS cluster name"
  type        = string
}

variable "aks_cluster_dns_prefix" {
  description = "AKS cluster dns prefix"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "virtual_network_name" {
  description = "Virtual network name"
  type        = string
}

variable "aks_node_pool_subnet_address_prefix" {
  description = "Subnet prefix of AKS node pool"
  type        = string
}

variable "aks_node_pool_resource_group_name" {
  description = "Resource group name of AKS node pool"
  type        = string
}

variable "aks_node_pool_subnet_name" {
  description = "Subnet name of AKS node pool"
  type        = string
}

variable "aks_node_pool_subnet_route_table_name" {
  description = "Route table name of AKS node pool"
  type        = string
}

variable "aks_load_balancer_subnet_name" {
  description = "Subnet name of AKS load balancer"
  type        = string
}

variable "aks_load_balancer_subnet_network_security_group_name" {
  description = "Network security group name of AKS load balancer"
  type        = string
}

variable "aks_node_pool_subnet_network_security_group_name" {
  description = "Network security group name of AKS node pool"
  type        = string
}

variable "tags" {
  description = "Tags for the resource"
  type        = map(string)
}

variable "force_upgrade_enabled" {
  description = "This field instructs the upgrade operation to bypass upgrade protections"
  type        = bool
  default     = false
}

variable "effect_until_date_force_upgrade" {
  description = "Optional RFC3339 timestamp until which force upgrade is effective"
  type        = string
  default     = "2006-01-01T00:00:00Z"
}

variable "aks_admin_username" {
  description = "Admin username for AKS"
  type        = string
}

variable "aks_public_ssh_key_path" {
  description = "Public SSH key path for AKS. Ignored when enable_linux_profile_ssh = false (default empty makes the input optional for that case)."
  type        = string
  default     = ""
}

variable "aks_admin_group_object_ids" {
  default     = []
  description = "Admin group object ids for AKS"
  type        = list(string)
}

variable "kubernetes_version" {
  description = "Kubernetes version"
  type        = string
}

variable "default_node_pool_count" {
  description = "Default node pool count"
  type        = number
}

variable "default_node_pool_vm_size" {
  description = "Default node pool vm size"
  type        = string
}

variable "default_node_pool_orchestrator_version" {
  description = "Default node pool orchestrator version"
  type        = string
}

variable "default_node_pool_only_critical_addons_enabled" {
  description = "Enabling this option will taint default node pool with CriticalAddonsOnly=true:NoSchedule taint"
  type        = bool
}

variable "default_node_pool_availability_zones" {
  description = "Default node pool availability zones"
  type        = list(string)
}

variable "default_node_pool_os_disk_size_gb" {
  description = "Default node pool os disk size in GB"
  type        = number
}

variable "default_node_pool_os_disk_type" {
  default     = "Ephemeral"
  description = "Default node pool os disk type. Possible values are Ephemeral and Managed."
  type        = string
}

variable "default_node_pool_enable_auto_scaling" {
  default     = "true"
  description = "Default node pool enable auto scaling"
  type        = bool
}

variable "default_node_pool_max_count" {
  description = "Default node pool max count"
  type        = number
}

variable "default_node_pool_min_count" {
  description = "Default node pool min count"
  type        = number
}

variable "default_node_pool_max_pods" {
  description = "Default node pool max pods"
  type        = number
}

variable "api_server_authorized_ip_ranges" {
  description = "List of authorized IP ranges for the Kubernetes API server"
  type        = list(string)
}

variable "service_cidr" {
  description = "Service CIDR"
  type        = string
}

variable "dns_service_ip" {
  description = "DNS service IP"
  type        = string
}

variable "log_analytics_workspace_id" {
  description = "Log analytics workspace id"
  type        = string
}

variable "msi_auth_for_monitoring_enabled" {
  description = "Enable MSI auth for monitoring"
  type        = bool
  default     = false
}

variable "azure_policy_enabled" {
  description = "Enable Azure policy"
  type        = bool
}

variable "http_application_routing_enabled" {
  default     = false
  description = "Enable HTTP application routing"
  type        = bool
}

variable "sku_tier" {
  default     = "Free"
  description = "SKU tier of application gateway"
  type        = string
}

variable "firewall_subnet_address_prefix" {
  description = "Subnet prefix of firewall"
  type        = string
}

variable "private_cluster_enabled" {
  default     = false
  description = "Enable private cluster"
  type        = bool
}

variable "internal_loadbalancer_subnet_address_prefix" {
  description = "Subnet prefix of internal load balancer"
  type        = string
}

variable "firewall_private_ip" {
  description = "Private IP of firewall"
  type        = string
}

variable "application_gateway_subnet_address_prefix" {
  description = "Subnet prefix of application gateway"
  type        = string
  default     = null
}

variable "aks_azure_rbac_enabled" {
  default     = false
  description = "Role based access control based on azure AD enabled"
  type        = bool
}

variable "node_pool_name" {
  description = "Default node pool name"
  type        = string
}

variable "private_cluster_public_fqdn_enable" {
  default     = false
  description = "Specifies whether a public FQDN for this private cluster should be added."
  type        = bool
}

variable "aks_nodepool_subnet_private_endpoint_network_policies" {
  default     = "Disabled"
  description = "Enable or Disable network policies for the private endpoint on the subnet. Possible values are Disabled, Enabled, NetworkSecurityGroupEnabled and RouteTableEnabled"
  type        = string
}

variable "internal_load_balancer_subnet_private_endpoint_network_policies" {
  default     = "Disabled"
  description = "Enable or Disable network policies for the private endpoint on the subnet. Possible values are Disabled, Enabled, NetworkSecurityGroupEnabled and RouteTableEnabled"
  type        = string
}

variable "private_dns_zone_id" {
  description = "Private DNS zone id"
  type        = string
}

variable "identity_type" {
  description = "Identity type"
  type        = string
  default     = "SystemAssigned"
}

variable "user_assigned_identity_id" {
  description = "User assigned identity id"
  type        = string
  default     = ""
}

variable "user_assigned_identity_principal_id" {
  description = "User assigned identity principal id"
  type        = string
  default     = ""
}

variable "nsg_rule_apgw_inbound_allow_enabled" {
  description = "Enable or Disable nsg rule for application gateway inbound allow"
  type        = bool
  default     = false
}

variable "workload_identity_enabled" {
  default     = false
  description = "Enable workload identity in AKS cluster"
  type        = bool
}

variable "oidc_issuer_enabled" {
  default     = false
  description = "Enable OIDC URL in AKS cluster"
  type        = bool
}

variable "key_vault_secrets_provider_enabled" {
  default     = false
  description = "Enable key vault secrets provider"
  type        = bool
}

variable "secret_rotation_enabled" {
  description = "Enable secret rotation"
  type        = bool
  default     = false
}

variable "default_node_pool_drain_timeout_in_minutes" {
  description = "Default node pool drain timeout in minutes"
  type        = number
  default     = 30
}

variable "default_node_pool_soak_duration_in_minutes" {
  description = "Default node pool soak duration in minutes"
  type        = number
  default     = 0
}

variable "default_node_pool_max_surge" {
  description = "Default node pool max surge"
  type        = string
  default     = "33%"
}

variable "image_cleaner_interval_hours" {
  description = "Image cleaner interval hours"
  type        = number
  default     = 48
}

variable "node_os_upgrade_channel" {
  description = "Node OS upgrade channel"
  type        = string
  default     = "NodeImage"
}

variable "image_cleaner_enabled" {
  description = "Enable image cleaner"
  type        = bool
  default     = false
}

variable "cost_analysis_enabled" {
  description = "Enable cost analysis"
  type        = bool
  default     = false
}

# --- Added inputs (all default-preserving) ----------------------------------
# All defaults match the previously hardcoded behaviour, so existing callers
# plan no diff. Opt in to the new capabilities per-caller.

variable "local_account_disabled" {
  description = "True = Entra + AKS RBAC only; no local admin kubeconfig. Default false preserves prior behaviour."
  type        = bool
  default     = false
}

variable "enable_linux_profile_ssh" {
  description = "When true (default), cluster gets linux_profile with the SSH key at aks_public_ssh_key_path. Set false to skip the block entirely (e.g. local accounts disabled, Entra-only)."
  type        = bool
  default     = true
}

variable "enable_oms_agent" {
  description = "When true (default), attaches oms_agent to log_analytics_workspace_id. Set false when diagnostics are instrumented from a separate layer."
  type        = bool
  default     = true
}

variable "network_plugin" {
  description = "AKS CNI. \"azure\" (default — preserves prior behaviour), \"kubenet\", or \"none\" for BYO CNI (e.g. BYO Cilium via a follow-on helm_release)."
  type        = string
  default     = "azure"

  validation {
    condition     = contains(["azure", "kubenet", "none"], var.network_plugin)
    error_message = "network_plugin must be \"azure\", \"kubenet\" or \"none\"."
  }
}

variable "network_plugin_mode" {
  description = "Azure CNI mode. \"overlay\" for Azure CNI Overlay; null for classic pod-per-node-IP. Ignored when network_plugin = \"none\"."
  type        = string
  default     = null
}

variable "network_policy" {
  description = "Network policy engine. \"calico\" preserves prior behaviour. Ignored when network_plugin = \"none\" (BYO CNI handles its own policy)."
  type        = string
  default     = "calico"
}

variable "pod_cidr" {
  description = "Pod CIDR. Ignored when network_plugin = \"none\" (BYO CNI handles IPAM)."
  type        = string
  default     = null
}

variable "default_node_pool_temporary_name_for_rotation" {
  description = "Temporary pool name for in-place vm_size / zones rotation. <= 12 chars."
  type        = string
  default     = null
}

variable "default_node_pool_capacity_reservation_group_id" {
  description = "Capacity Reservation Group ID the default pool draws from. Null = on-demand."
  type        = string
  default     = null
}
