<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-log-analytics-workspace

Azure Log Analytics workspace Terraform building block module.

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) (>= 1.9)

- <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) (>=4.20.0)

## Providers

The following providers are used by this module:

- <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) (4.76.0)

## Required Inputs

The following input variables are required:

### <a name="input_name"></a> [name](#input\_name)

Description: Name of the Log Analytics workspace.

Type: `string`

### <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name)

Description: Name of the resource group in which the Log Analytics workspace will be created.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_daily_quota_gb"></a> [daily\_quota\_gb](#input\_daily\_quota\_gb)

Description: The workspace daily quota for ingestion in GB. Defaults to -1 (unlimited).

Type: `number`

Default: `-1`

### <a name="input_identity"></a> [identity](#input\_identity)

Description: Managed identity configuration for the Log Analytics workspace.

Type:

```hcl
object({
    type         = string
    identity_ids = optional(list(string))
  })
```

Default: `null`

### <a name="input_internet_ingestion_enabled"></a> [internet\_ingestion\_enabled](#input\_internet\_ingestion\_enabled)

Description: Whether internet ingestion is enabled for the workspace.

Type: `bool`

Default: `true`

### <a name="input_internet_query_enabled"></a> [internet\_query\_enabled](#input\_internet\_query\_enabled)

Description: Whether internet query is enabled for the workspace.

Type: `bool`

Default: `true`

### <a name="input_local_authentication_enabled"></a> [local\_authentication\_enabled](#input\_local\_authentication\_enabled)

Description: Whether local authentication methods (in addition to Microsoft Entra) are allowed for the workspace. Replaces the deprecated local\_authentication\_disabled.

Type: `bool`

Default: `true`

### <a name="input_location"></a> [location](#input\_location)

Description: Location of the resource group in which the Log Analytics workspace will be created, if not set it will be the same as the resource group.

Type: `string`

Default: `""`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_reservation_capacity_in_gb_per_day"></a> [reservation\_capacity\_in\_gb\_per\_day](#input\_reservation\_capacity\_in\_gb\_per\_day)

Description: The capacity reservation level in GB per day for the workspace. Only used when sku is CapacityReservation.

Type: `number`

Default: `null`

### <a name="input_retention_in_days"></a> [retention\_in\_days](#input\_retention\_in\_days)

Description: The workspace data retention in days. Possible values are between 30 and 730.

Type: `number`

Default: `30`

### <a name="input_sku"></a> [sku](#input\_sku)

Description: SKU of the Log Analytics workspace. Possible values are Free, PerNode, Premium, Standard, Standalone, Unlimited, CapacityReservation, PerGB2018 and LACluster.

Type: `string`

Default: `"PerGB2018"`

### <a name="input_tags"></a> [tags](#input\_tags)

Description: A map of tags to assign to the Log Analytics workspace.

Type: `map(string)`

Default: `{}`

## Outputs

The following outputs are exported:

### <a name="output_log_analytics_workspace"></a> [log\_analytics\_workspace](#output\_log\_analytics\_workspace)

Description: The Log Analytics workspace resource.

## Resources

The following resources are used by this module:

- [azurerm_log_analytics_workspace.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/log_analytics_workspace) (resource)
- [azurerm_resource_group.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) (data source)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "example" {
  source = "../.."

  name                = "example-law"
  resource_group_name = "example-rg"
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->