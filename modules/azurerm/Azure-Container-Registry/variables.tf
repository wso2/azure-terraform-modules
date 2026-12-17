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

variable "name" {
  description = "The name of the Container Registry."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group in which to create the Container Registry."
  type        = string
}

variable "location" {
  description = "The Azure location in which to create the Container Registry."
  type        = string
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
}

variable "georeplication_locations" {
  default     = []
  description = "A list of Azure locations where the Container Registry should be geo-replicated."
  type = list(object({
    location    = string
    zrs_enabled = bool
  }))
}

variable "public_network_access_enabled" {
  default     = false
  description = "Should public network access be allowed for the Container Registry?"
  type        = bool
}

variable "admin_enabled" {
  description = "Enable the admin user (shared push/pull credential). Default true preserves prior behaviour; set false to force AAD / managed-identity auth only."
  type        = bool
  default     = true
}

variable "data_endpoint_enabled" {
  description = "Required when geo-replicas are consumed over Private Endpoint — each replica gets its own data-endpoint subresource."
  type        = bool
  default     = false
}

variable "network_rule_bypass_option" {
  description = "Allow trusted Microsoft services to bypass network_rule_set. \"None\" or \"AzureServices\"."
  type        = string
  default     = "AzureServices"

  validation {
    condition     = contains(["None", "AzureServices"], var.network_rule_bypass_option)
    error_message = "network_rule_bypass_option must be \"None\" or \"AzureServices\"."
  }
}

variable "global_endpoint_routing_enabled" {
  description = "Per-replica flag required on recent azurerm provider versions (>=5.x). Leaves routing on all replicas globally (prior default); set false to keep traffic regional."
  type        = bool
  default     = true
}

variable "network_rule_set_default_action" {
  default     = "Allow"
  description = "The default action of the network rule set."
  type        = string
}

variable "network_rules" {
  default     = null
  description = "A set of network rules associated with the Container Registry."
  type = object({
    ip_rules = list(string)
  })
}
