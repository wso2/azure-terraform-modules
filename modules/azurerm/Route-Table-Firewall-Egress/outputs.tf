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

output "route_table_id" {
  depends_on = [azurerm_route_table.route_table_firewall_egress]
  value      = azurerm_route_table.route_table_firewall_egress.id
}

output "route_table_name" {
  depends_on = [azurerm_route_table.route_table_firewall_egress]
  value      = azurerm_route_table.route_table_firewall_egress.name
}
