/*
 * # wanted-cloud/terraform-azure-log-analytics-workspace
 *
 * Azure Log Analytics workspace Terraform building block module.
 */

resource "azurerm_log_analytics_workspace" "this" {
  name                = var.name
  location            = var.location != "" ? var.location : data.azurerm_resource_group.this.location
  resource_group_name = data.azurerm_resource_group.this.name

  sku                                = var.sku
  retention_in_days                  = var.retention_in_days
  daily_quota_gb                     = var.daily_quota_gb
  internet_ingestion_access_type     = var.internet_ingestion_enabled ? "Enabled" : "Disabled"
  internet_query_access_type         = var.internet_query_enabled ? "Enabled" : "Disabled"
  reservation_capacity_in_gb_per_day = var.reservation_capacity_in_gb_per_day
  local_authentication_enabled       = var.local_authentication_enabled

  dynamic "identity" {
    for_each = var.identity != null ? [1] : []
    content {
      type         = var.identity.type
      identity_ids = var.identity.identity_ids
    }
  }

  tags = merge(local.metadata.tags, var.tags)

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azurerm_log_analytics_workspace"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azurerm_log_analytics_workspace"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azurerm_log_analytics_workspace"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azurerm_log_analytics_workspace"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}
