data "azurerm_resource_group" "la_rg_name" {
  name = var.rg_name
}

# consumption logic app 
resource "azurerm_logic_app_workflow" "capacity_la" {
  name                = "la-${var.basename}-${var.tags_list["Environment"]}-01"
  location            = data.azurerm_resource_group.la_rg_name.location
  resource_group_name = data.azurerm_resource_group.la_rg_name.name

  tags = var.tags_list

  count = var.la_type == "consumption" ? 1 : 0 # if true create 1 sztuka of resource if not 0

  # this is the important bit: it allows to ignore the whatever is being put as parameters and 
  # inside the LA itself, so we can provision empty containers as infrastrucure and not care 
  # about the state drift and other horrible things
  lifecycle {
    ignore_changes = [
      parameters,
      workflow_parameters,
    ]
  }
}

# standard logic app, haven't tested this one yet
resource "azurerm_logic_app_standard" "standard_la" {
  name                = "la-${var.basename}-${var.tags_list["Environment"]}-01"
  location            = data.azurerm_resource_group.la_rg_name.location
  resource_group_name = data.azurerm_resource_group.la_rg_name.name

  app_service_plan_id        = var.la_service_plan
  storage_account_name       = var.la_storage_account_name
  storage_account_access_key = var.la_storage_account_key


  tags = var.tags_list

  count = var.la_type == "standard" ? 1 : 0 # if true create 1 sztuka of resource if not 0

  # lifecycle validation to fail 
  lifecycle {
    precondition {
      condition     = var.la_service_plan != "unset"
      error_message = "Standard Logic App requires la_service_plan to be specified."
    }

    precondition {
      condition     = var.la_storage_account_name != "unset"
      error_message = "Standard Logic App requires la_storage_account_name to be specified."
    }

    precondition {
      condition     = var.la_storage_account_key != "unset"
      error_message = "Standard Logic App requires la_storage_account_key to be specified."
    }
  }
}