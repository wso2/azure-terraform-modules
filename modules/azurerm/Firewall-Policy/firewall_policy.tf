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

# Policy-mode Firewall Policy. Pair with Firewall-Policy-Rule-Collection-Group
# (one or many) + Firewall-Policy-Mode (the firewall itself).
resource "azurerm_firewall_policy" "firewall_policy" {
  #checkov:skip=CKV_AZURE_220:IDPS mode is caller-controlled
  name                     = var.name
  location                 = var.location
  resource_group_name      = var.resource_group_name
  sku                      = var.sku
  threat_intelligence_mode = var.threat_intelligence_mode
  tags                     = var.tags

  dynamic "dns" {
    for_each = var.dns_proxy_enabled ? [1] : []
    content {
      proxy_enabled = true
    }
  }

  dynamic "threat_intelligence_allowlist" {
    for_each = var.threat_intelligence_allowlist == null ? [] : [1]
    content {
      fqdns        = var.threat_intelligence_allowlist.fqdns
      ip_addresses = var.threat_intelligence_allowlist.ip_addresses
    }
  }

  dynamic "intrusion_detection" {
    for_each = var.idps_mode == "Off" ? [] : [1]
    content {
      mode = var.idps_mode

      dynamic "signature_overrides" {
        for_each = var.idps_signature_overrides
        content {
          id    = signature_overrides.value.id
          state = signature_overrides.value.state
        }
      }

      dynamic "traffic_bypass" {
        for_each = var.idps_traffic_bypass
        content {
          name                  = traffic_bypass.value.name
          description           = traffic_bypass.value.description
          protocol              = traffic_bypass.value.protocol
          source_addresses      = traffic_bypass.value.source_addresses
          destination_addresses = traffic_bypass.value.destination_addresses
          destination_ports     = traffic_bypass.value.destination_ports
        }
      }
    }
  }

  lifecycle {
    precondition {
      condition     = var.idps_mode == "Off" || var.sku == "Premium"
      error_message = "IDPS requires sku = \"Premium\"."
    }
  }
}
