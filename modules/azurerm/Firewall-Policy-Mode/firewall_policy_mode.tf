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

# Policy-mode azurerm_firewall. Classic Firewall wrap takes inline rules and
# doesn't accept firewall_policy_id — this wrap complements the Firewall-Policy
# + Firewall-Policy-Rule-Collection-Group wraps.
#
# Subnet + PIPs are passed in by ID (non-composite) because AzureFirewallSubnet
# has mandated naming (use Named-Subnet-No-NSG) and PIPs are usually per-tenant.
resource "azurerm_firewall" "firewall" {
  #checkov:skip=CKV_AZURE_216:Threat intel mode is set on the attached policy
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name            = var.sku_name
  sku_tier            = var.sku_tier
  firewall_policy_id  = var.firewall_policy_id
  zones               = var.zones
  tags                = var.tags

  ip_configuration {
    name                 = "fw-ipconfig"
    subnet_id            = var.firewall_subnet_id
    public_ip_address_id = var.primary_public_ip_id
  }

  dynamic "ip_configuration" {
    for_each = var.extra_ip_configurations
    content {
      name                 = "fw-ipconfig-${ip_configuration.key}"
      public_ip_address_id = ip_configuration.value.public_ip_address_id
    }
  }
}
