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

variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "node_resource_group" {
  description = "MC_... resource group name. AKS creates it on cluster create."
  type        = string
}

variable "dns_prefix" {
  type = string
}

variable "kubernetes_version" {
  description = "Null = AKS default for the region."
  type        = string
  default     = null
}

variable "sku_tier" {
  type    = string
  default = "Standard"
}

variable "tenant_id" {
  type = string
}

# --- Cluster-wide switches ---------------------------------------------------

variable "private_cluster_enabled" {
  type    = bool
  default = true
}

variable "private_dns_zone_id" {
  description = "\"System\", \"None\", or a custom zone ID."
  type        = string
  default     = "System"
}

variable "local_account_disabled" {
  description = "True = Entra + AKS RBAC only, no local admin kubeconfig."
  type        = bool
  default     = true
}

variable "oidc_issuer_enabled" {
  type    = bool
  default = true
}

variable "workload_identity_enabled" {
  type    = bool
  default = true
}

variable "azure_rbac_enabled" {
  type    = bool
  default = true
}

variable "admin_group_object_ids" {
  description = "Entra groups granted Kubernetes cluster-admin."
  type        = list(string)
  default     = []
}

# --- User-assigned identity --------------------------------------------------

variable "user_assigned_identity_ids" {
  description = "Exactly one UAI ID in the list (AKS supports one). Caller creates the UAI (e.g. via User-Assigned-Identity wrap)."
  type        = list(string)

  validation {
    condition     = length(var.user_assigned_identity_ids) == 1
    error_message = "Pass exactly one UAI ID."
  }
}

# --- Default (system) node pool ----------------------------------------------

variable "default_node_pool" {
  description = "System pool. Immutable: zones changes REPLACE the cluster."
  type = object({
    name                          = optional(string, "agentpool")
    vm_size                       = string
    node_count                    = number
    vnet_subnet_id                = string
    orchestrator_version          = optional(string)
    zones                         = optional(list(string), ["1", "2", "3"])
    only_critical_addons_enabled  = optional(bool, true)
    temporary_name_for_rotation   = optional(string, "agenttmp")
    capacity_reservation_group_id = optional(string)
    max_surge                     = optional(string, "10%")
  })
}

# --- Network profile ---------------------------------------------------------

variable "network_plugin" {
  description = "\"none\" (BYO Cilium) or \"azure\" (Overlay)."
  type        = string
  default     = "none"

  validation {
    condition     = contains(["azure", "none"], var.network_plugin)
    error_message = "network_plugin must be \"azure\" or \"none\"."
  }
}

variable "network_policy" {
  description = "Ignored when network_plugin = \"none\"."
  type        = string
  default     = "calico"
}

variable "pod_cidr" {
  description = "Ignored when network_plugin = \"none\"."
  type        = string
  default     = "10.244.0.0/16"
}

variable "service_cidr" {
  description = "Immutable — change REPLACES the cluster."
  type        = string
}

variable "dns_service_ip" {
  description = "Must be the 10th address of service_cidr."
  type        = string

  validation {
    condition     = can(cidrhost(var.service_cidr, 0)) && cidrhost(var.service_cidr, 10) == var.dns_service_ip
    error_message = "dns_service_ip must be the 10th address of service_cidr."
  }
}

variable "outbound_type" {
  description = "\"userDefinedRouting\" when the node subnet routes 0.0.0.0/0 to a firewall. Immutable."
  type        = string
  default     = "userDefinedRouting"
}

variable "load_balancer_sku" {
  type    = string
  default = "standard"
}

# --- Timeouts (private clusters can exceed 90m) ------------------------------

variable "timeout_create" {
  type    = string
  default = "3h"
}

variable "timeout_update" {
  type    = string
  default = "2h"
}

variable "timeout_delete" {
  type    = string
  default = "2h"
}
