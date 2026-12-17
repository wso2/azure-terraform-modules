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

variable "sku" {
  description = "Must be \"Premium\" to use IDPS / TLS inspection."
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.sku)
    error_message = "sku must be \"Standard\" or \"Premium\"."
  }
}

variable "threat_intelligence_mode" {
  type    = string
  default = "Alert"

  validation {
    condition     = contains(["Off", "Alert", "Deny"], var.threat_intelligence_mode)
    error_message = "threat_intelligence_mode must be \"Off\", \"Alert\" or \"Deny\"."
  }
}

variable "threat_intelligence_allowlist" {
  type = object({
    fqdns        = list(string)
    ip_addresses = list(string)
  })
  default = null
}

variable "dns_proxy_enabled" {
  description = "Required when rule collections reference destination_fqdns."
  type        = bool
  default     = false
}

variable "idps_mode" {
  description = "IDPS mode. Anything but \"Off\" requires sku = \"Premium\"."
  type        = string
  default     = "Off"

  validation {
    condition     = contains(["Off", "Alert", "Deny"], var.idps_mode)
    error_message = "idps_mode must be \"Off\", \"Alert\" or \"Deny\"."
  }
}

variable "idps_signature_overrides" {
  type = list(object({
    id    = string
    state = string
  }))
  default = []
}

variable "idps_traffic_bypass" {
  type = list(object({
    name                  = string
    description           = string
    protocol              = string
    source_addresses      = list(string)
    destination_addresses = list(string)
    destination_ports     = list(string)
  }))
  default = []
}
