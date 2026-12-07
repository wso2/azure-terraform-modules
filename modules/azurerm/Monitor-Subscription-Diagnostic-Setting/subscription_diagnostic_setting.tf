# -------------------------------------------------------------------------------------
#
# Copyright (c) 2026, WSO2 LLC. (https://www.wso2.com) All Rights Reserved.
#
# WSO2 LLC. licenses this file to you under the Apache License,
# Version 2.0 (the "License"); you may not use this file except
# in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied. See the License for the
# specific language governing permissions and limitations
# under the License.
#
# --------------------------------------------------------------------------------------

resource "azurerm_monitor_diagnostic_setting" "subscription_diagnostic_setting" {
  name                           = var.log_setting_name
  target_resource_id             = "/subscriptions/${var.subscription_id}"
  log_analytics_workspace_id     = var.archival_locations.log_analytics_workspace_id != "" ? var.archival_locations.log_analytics_workspace_id : null
  storage_account_id             = var.archival_locations.archival_storage_account_id != "" ? var.archival_locations.archival_storage_account_id : null
  eventhub_authorization_rule_id = var.archival_locations.eventhub_authorization_rule_id != "" ? var.archival_locations.eventhub_authorization_rule_id : null
  eventhub_name                  = var.archival_locations.eventhub_name != "" ? var.archival_locations.eventhub_name : null

  dynamic "enabled_log" {
    for_each = toset([for s in var.required_log_categories : s.category_name])
    content {
      category = enabled_log.value
    }
  }
}
