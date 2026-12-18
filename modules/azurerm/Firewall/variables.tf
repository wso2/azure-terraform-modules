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

variable "firewall_name" {
  description = "Name of the Firewall"
  type        = string
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure Region."
  type        = string
}

variable "tags" {
  description = "Tags for the Firewall."
  type        = map(string)
}

variable "virtual_network_name" {
  description = "The name of the Virtual Network in which to create the Firewall."
  type        = string
}

variable "subnet_address_prefixes" {
  description = "The address prefixes to use for the subnet."
  type        = string
}

variable "zones" {
  description = "The Availability Zones in which to create the Firewall."
  type        = list(string)
}

variable "sku_name" {
  default     = "AZFW_VNet"
  description = "SKU name of the Firewall. Possible values are AZFW_Hub and AZFW_VNet"
  type        = string
}

variable "sku_tier" {
  default     = "Standard"
  description = "SKU tier of the Firewall. Possible values are Premium and Standard"
  type        = string
}

variable "public_ip_prefixes" {
  description = "Map of public IPs to create and attach as firewall ip_configurations. public_ip_prefix_id is optional — null yields a standalone standard Public IP (default); set it when IPs should be drawn from a reserved prefix."
  type = map(object({
    public_ip_name         = string
    fw_ip_association_name = string
    public_ip_prefix_id    = optional(string)
  }))
}

variable "public_ip_zones" {
  description = "Availability zones for the firewall public IPs. Default [1, 2, 3] preserves prior behaviour; pass [] in regions without zones (e.g. UK West)."
  type        = list(number)
  default     = [1, 2, 3]
}

variable "extra_ip_configurations" {
  description = "Additional ip_configurations for caller-owned azurerm_public_ips (BYO). Map key -> { public_ip_address_id }. Used when ingress IPs are allocated at a higher layer and referenced from rule collection groups without a cycle through this module's outputs."
  type = map(object({
    public_ip_address_id = string
  }))
  default = {}
}

variable "private_endpoint_network_policies" {
  default     = "Disabled"
  description = "Enable or Disable network policies for the private endpoint on the subnet. Possible values are Disabled, Enabled, NetworkSecurityGroupEnabled and RouteTableEnabled"
  type        = string
}

variable "firewall_policy_id" {
  description = "Attach a modern azurerm_firewall_policy. Null (default) preserves classic-mode behaviour where rules attach via azurerm_firewall_*_rule_collection resources."
  type        = string
  default     = null
}
