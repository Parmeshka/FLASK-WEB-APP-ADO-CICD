param location string = resourceGroup().location
param rgName string = resourceGroup().name
param appServicePlanName string = 'asp-basiccicd'
param webAppName string

resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: appServicePlanName
  location: location
  sku: {
    name: 'B1'
    tier: 'Basic'
    size: 'B1'
    capacity: 1
  }
  kind: 'linux'
  properties: {
    reserved: true
  }
}

resource app 'Microsoft.Web/sites@2023-12-01' = {
  name: webAppName
  location: location
  properties: {
    serverFarmId: plan.id
    siteConfig: {
      linuxFxVersion: 'PYTHON|3.11'
      appSettings: [
        { name: 'WEBSITE_RUN_FROM_PACKAGE', value: '0' }
        { name: 'SCM_DO_BUILD_DURING_DEPLOYMENT', value: '1' }
        { name: 'WEBSITES_PORT', value: '8000' }
        { name: 'PYTHON_ENABLE_GUNICORN_MULTIWORKER', value: 'true' }
        { name: 'GUNICORN_CMD_ARGS', value: '--bind=0.0.0.0:8000 --workers=2' }
        { name: 'STARTUP_COMMAND', value: 'python -m gunicorn app:app' }
      ]
    }
    httpsOnly: true
  }
}

output siteUrl string = 'https://' + app.properties.defaultHostName