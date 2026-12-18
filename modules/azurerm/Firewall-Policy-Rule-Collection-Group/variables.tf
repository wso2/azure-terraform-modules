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

variable "firewall_policy_id" {
  type = string
}

variable "priority" {
  type = number
}

variable "nat_rule_collections" {
  description = "DNAT rule collections. Order within list controls priority offsets."
  type = list(object({
    name     = string
    priority = number
    action   = optional(string, "Dnat")
    rules = list(object({
      name                = string
      protocols           = list(string)
      source_addresses    = list(string)
      destination_address = string
      destination_ports   = list(string)
      translated_address  = string
      translated_port     = number
    }))
  }))
  default = []
}

variable "network_rule_collections" {
  type = list(object({
    name     = string
    priority = number
    action   = optional(string, "Allow")
    rules = list(object({
      name                  = string
      protocols             = list(string)
      source_addresses      = list(string)
      destination_addresses = optional(list(string))
      destination_fqdns     = optional(list(string))
      destination_ports     = list(string)
    }))
  }))
  default = []
}

variable "application_rule_collections" {
  type = list(object({
    name     = string
    priority = number
    action   = optional(string, "Allow")
    rules = list(object({
      name = string
      protocols = list(object({
        type = string
        port = number
      }))
      source_addresses      = list(string)
      destination_fqdns     = optional(list(string))
      destination_fqdn_tags = optional(list(string))
    }))
  }))
  default = []
}
