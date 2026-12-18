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

output "vm_id" {
  value = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.vm.name
}

output "vm_private_ip_address" {
  value = azurerm_linux_virtual_machine.vm.private_ip_address
}

output "vm_identity_principal_id" {
  description = "Only populated when identity_type contains \"SystemAssigned\"."
  value       = try(azurerm_linux_virtual_machine.vm.identity[0].principal_id, null)
}

output "nic_id" {
  value = azurerm_network_interface.nic.id
}
