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

variable "subnet_name" {
  description = "Subnet name — used as-is with no prefix (Azure mandates exact names for AzureFirewallSubnet, AzureBastionSubnet, GatewaySubnet, AzureFirewallManagementSubnet)."
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "virtual_network_name" {
  type = string
}

variable "address_prefixes" {
  type = list(string)
}

variable "private_endpoint_network_policies" {
  type    = string
  default = "Disabled"
}

variable "delegation" {
  description = "Optional subnet delegation."
  type = list(object({
    delegation_name            = string
    service_delegation_name    = string
    service_delegation_actions = list(string)
  }))
  default = []
}
