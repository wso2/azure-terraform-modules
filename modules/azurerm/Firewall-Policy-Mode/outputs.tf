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

output "firewall_id" {
  value = azurerm_firewall.firewall.id
}

output "firewall_name" {
  value = azurerm_firewall.firewall.name
}

output "firewall_private_ip" {
  description = "Next hop for spoke egress UDRs."
  value       = azurerm_firewall.firewall.ip_configuration[0].private_ip_address
}
