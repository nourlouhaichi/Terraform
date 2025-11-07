# modules/sql-server/main.tf
resource "azurerm_mssql_server" "this" {
  name                         = "bookmark-sqlserver-${var.suffix}"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.admin_login
  administrator_login_password = var.admin_password

  tags = var.tags
}

# Database pour Book Service
resource "azurerm_mssql_database" "book_db" {
  name         = "book-service"
  server_id    = azurerm_mssql_server.this.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = var.database_size_gb
  sku_name     = var.database_sku

  tags = merge(var.tags, {
    service = "book"
  })

  lifecycle {
    prevent_destroy = true
  }
}

# Database pour Review Service
resource "azurerm_mssql_database" "review_db" {
  name         = "review-service"
  server_id    = azurerm_mssql_server.this.id
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = var.database_size_gb
  sku_name     = var.database_sku

  tags = merge(var.tags, {
    service = "review"
  })

  lifecycle {
    prevent_destroy = true
  }
}