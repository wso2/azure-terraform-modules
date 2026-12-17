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

variable "vm_name" {
  type = string
}

variable "nic_name" {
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

variable "size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_ssh_public_key" {
  description = "SSH public key as a string (OpenSSH format). Inline — not a file path."
  type        = string
  sensitive   = true
}

variable "subnet_id" {
  type = string
}

variable "private_ip_address_allocation" {
  type    = string
  default = "Dynamic"

  validation {
    condition     = contains(["Dynamic", "Static"], var.private_ip_address_allocation)
    error_message = "private_ip_address_allocation must be \"Dynamic\" or \"Static\"."
  }
}

variable "private_ip_address" {
  description = "Required when private_ip_address_allocation = \"Static\"."
  type        = string
  default     = null
}

# Marketplace image — distinct from the custom-image VM wraps which only take source_image_id.
variable "image_publisher" {
  type = string
}

variable "image_offer" {
  type = string
}

variable "image_sku" {
  type = string
}

variable "image_version" {
  description = "Pin to a dated version (e.g. \"22.04.202411150\"). Never \"latest\" — image changes trigger silent VM recreation."
  type        = string
}

variable "os_disk_caching" {
  type    = string
  default = "ReadWrite"
}

variable "os_disk_storage_account_type" {
  type    = string
  default = "StandardSSD_LRS"
}

variable "os_disk_size_gb" {
  type    = number
  default = 64
}

variable "identity_type" {
  type    = string
  default = "SystemAssigned"

  validation {
    condition     = contains(["SystemAssigned", "UserAssigned", "SystemAssigned, UserAssigned"], var.identity_type)
    error_message = "identity_type must be \"SystemAssigned\", \"UserAssigned\" or \"SystemAssigned, UserAssigned\"."
  }
}

variable "identity_ids" {
  description = "User-assigned identity IDs. Required when identity_type contains \"UserAssigned\"."
  type        = list(string)
  default     = []
}

variable "custom_data_b64" {
  description = "Base64-encoded cloud-init payload. Null = none."
  type        = string
  default     = null
  sensitive   = true
}
