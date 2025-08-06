resource "azurerm_storage_account" "saccount" {
    name                     = "sa${ lower(var.project) }${ var.environment }1802"
    resource_group_name      = azurerm_resource_group.rg.name
    location                 = var.location
    account_tier             = "Standard"
    account_replication_type = "LRS"

    tags = var.tags
}


# blob storage
resource "azurerm_storage_container" "c1" {
    name = "reportes-1802"
    container_access_type = "private"
    storage_account_id = azurerm_storage_account.saccount.id
}

resource "azurerm_storage_queue" "q1" {
    name = "requests-1802"
    storage_account_name = azurerm_storage_account.saccount.name
}
