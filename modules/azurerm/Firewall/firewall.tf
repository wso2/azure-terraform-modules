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

resource "azurerm_firewall" "azure_firewall" {
  name                = join("-", ["fw", var.firewall_name])
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
  zones               = var.zones
  sku_name            = var.sku_name
  sku_tier            = var.sku_tier
  firewall_policy_id  = var.firewall_policy_id

  dynamic "ip_configuration" {
    for_each = var.public_ip_prefixes
    iterator = ip

    content {
      name                 = var.public_ip_prefixes[ip.key].fw_ip_association_name
      subnet_id            = ip.key == local.public_ip_names[0] ? azurerm_subnet.firewall_subnet.id : null
      public_ip_address_id = azurerm_public_ip.firewall_public_ip[ip.key].id
    }
  }

  # Additional ip_configurations for caller-owned public IPs (e.g. per-spoke
  # DNAT ingress IPs created at a higher layer). Lets callers compose rule
  # collection groups referencing these IPs without a cycle through the
  # firewall module's outputs.
  dynamic "ip_configuration" {
    for_each = var.extra_ip_configurations
    content {
      name                 = "fw-ipconfig-${ip_configuration.key}"
      public_ip_address_id = ip_configuration.value.public_ip_address_id
    }
  }
}
