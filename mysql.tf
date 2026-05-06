resource "azurerm_mysql_flexible_server" "mysql" {
  name                   = "myapp-mysql-server"
  resource_group_name    = azurerm_resource_group.rg.name
  location               = azurerm_resource_group.rg.location

  administrator_login    = "manoj"
  administrator_password = "Chawakula%400113"

  sku_name = "B_Standard_B1ms"
  version  = "8.0.21"

  backup_retention_days = 7
  zone                  = "1"

  storage {
    size_gb = 20
  }

 
}

resource "azurerm_mysql_flexible_database" "db" {
  name                = "hospitaldb"
  resource_group_name = azurerm_resource_group.rg.name
  server_name         = azurerm_mysql_flexible_server.mysql.name
  charset             = "utf8"
  collation           = "utf8_unicode_ci"
}

# Allow VM Public IP
resource "azurerm_mysql_flexible_server_firewall_rule" "allow_vm" {
  name                = "allow-vm-ip"
  resource_group_name = azurerm_resource_group.rg.name
  server_name         = azurerm_mysql_flexible_server.mysql.name

  start_ip_address = azurerm_public_ip.pip.ip_address
  end_ip_address   = azurerm_public_ip.pip.ip_address


}

# Allow Azure Services
resource "azurerm_mysql_flexible_server_firewall_rule" "allow_azure" {
  name                = "allow-azure"
  resource_group_name = azurerm_resource_group.rg.name
  server_name         = azurerm_mysql_flexible_server.mysql.name

  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}