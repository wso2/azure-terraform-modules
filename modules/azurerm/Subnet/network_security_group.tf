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

# Azure rejects NSG association on AzureFirewallSubnet and GatewaySubnet;
# callers creating those subnets should pass create_nsg = false.
# Default true preserves prior behaviour.
resource "azurerm_network_security_group" "network_security_group" {
  count               = var.create_nsg ? 1 : 0
  name                = join("-", [var.nsg_abbreviation, var.network_security_group_name])
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

resource "azurerm_subnet_network_security_group_association" "network_security_group_association" {
  count                     = var.create_nsg ? 1 : 0
  subnet_id                 = azurerm_subnet.subnet.id
  network_security_group_id = azurerm_network_security_group.network_security_group[0].id
}

# Terraform moves the existing NSG + association to [0] automatically; the
# moved blocks just make the refactor explicit for readers.
moved {
  from = azurerm_network_security_group.network_security_group
  to   = azurerm_network_security_group.network_security_group[0]
}

moved {
  from = azurerm_subnet_network_security_group_association.network_security_group_association
  to   = azurerm_subnet_network_security_group_association.network_security_group_association[0]
}
