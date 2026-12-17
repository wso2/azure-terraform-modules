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

variable "sku_name" {
  type    = string
  default = "AZFW_VNet"

  validation {
    condition     = contains(["AZFW_VNet", "AZFW_Hub"], var.sku_name)
    error_message = "sku_name must be \"AZFW_VNet\" or \"AZFW_Hub\"."
  }
}

variable "sku_tier" {
  type    = string
  default = "Premium"

  validation {
    condition     = contains(["Standard", "Premium"], var.sku_tier)
    error_message = "sku_tier must be \"Standard\" or \"Premium\"."
  }
}

variable "zones" {
  type    = list(string)
  default = ["1", "2", "3"]
}

variable "firewall_policy_id" {
  description = "ID of a modern azurerm_firewall_policy (e.g. from the Firewall-Policy wrap)."
  type        = string
}

variable "firewall_subnet_id" {
  description = "AzureFirewallSubnet ID (caller creates it externally — use Named-Subnet-No-NSG)."
  type        = string
}

variable "primary_public_ip_id" {
  description = "Public IP used for egress (SNAT)."
  type        = string
}

variable "extra_ip_configurations" {
  description = "Additional per-tenant/per-spoke ingress PIPs. Each extra entry is a non-subnet ip_configuration attached to the firewall for DNAT rules to reference by destination address."
  type = map(object({
    public_ip_address_id = string
  }))
  default = {}
}
