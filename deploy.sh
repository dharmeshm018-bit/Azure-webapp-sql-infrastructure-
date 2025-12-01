#!/bin/bash
# Deploy Azure resources using ARM template
# Prerequisites: az cli installed and logged in (az login)

# Set variables - EDIT these before running
SUBSCRIPTION_ID=""
RESOURCE_GROUP="rg-sql-app"
LOCATION="eastus"
TEMPLATE_FILE="arm_template.json"

SITE_NAME="webapp-sql-sample-$(date +%s)"
SQL_SERVER="sqlserversample$(date +%s)"
SQL_DB="sqldb"
SQL_ADMIN="sqladminuser"
# Provide a strong password when prompted or set as env var
read -s -p "Enter SQL admin password: " SQL_PASSWORD
echo

STORAGE_ACCOUNT="stsample$(date +%s)"
APP_SERVICE_PLAN="asp-sql-sample"
APP_INSIGHTS="appi-sample-$(date +%s)"

# Create resource group
az group create -n $RESOURCE_GROUP -l $LOCATION

# Deploy template
az deployment group create   --resource-group $RESOURCE_GROUP   --template-file $TEMPLATE_FILE   --parameters siteName=$SITE_NAME location=$LOCATION sqlServerName=$SQL_SERVER sqlDbName=$SQL_DB sqlAdminUser=$SQL_ADMIN sqlAdminPassword=$SQL_PASSWORD storageAccountName=$STORAGE_ACCOUNT appServicePlanName=$APP_SERVICE_PLAN appInsightsName=$APP_INSIGHTS

# Show connection string guidance
echo ""
echo "Deployment complete. Next steps:"
echo "1) Configure SQL firewall to allow Azure services: "
echo "   az sql server firewall-rule create --resource-group $RESOURCE_GROUP --server $SQL_SERVER -n AllowAzureIps --start-ip-address 0.0.0.0 --end-ip-address 0.0.0.0"
echo "2) Get connection string (ADO.NET) and set it in App Service settings:"
echo "   az webapp config connection-string set --resource-group $RESOURCE_GROUP --name $SITE_NAME --settings DefaultConnection="Server=tcp:$SQL_SERVER.database.windows.net,1433;Initial Catalog=$SQL_DB;User ID=$SQL_ADMIN;Password=$SQL_PASSWORD;" --connection-string-type SQLAzure"
echo "3) Deploy your app via ZIP deploy or GitHub Actions."
