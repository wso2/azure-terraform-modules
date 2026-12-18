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

variable "server_name" {
  description = "Server name without the \"postgresql-\" prefix stripped — pass basename(server_id) from the PostgreSQL-Flexible-Server wrap output."
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "object_id" {
  description = "Entra object ID of the user or group being granted admin."
  type        = string
}

variable "principal_name" {
  description = "Display name of the admin (user UPN or group display name)."
  type        = string
}

variable "principal_type" {
  description = "\"User\", \"Group\" or \"ServicePrincipal\"."
  type        = string
  default     = "Group"

  validation {
    condition     = contains(["User", "Group", "ServicePrincipal"], var.principal_type)
    error_message = "principal_type must be \"User\", \"Group\" or \"ServicePrincipal\"."
  }
}
