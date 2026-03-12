# Basic Flask Web App → Azure Web App (CI/CD)

## Prereqs
- Azure DevOps project + Service Connection `SC-Azure-Sub`
- Resource Group name: `rg-webapp-cicd` (created automatically)

## Run
1. Create pipeline from `pipelines/azure-devops-webapp.yml`.
2. On success, browse `https://<webAppName>.azurewebsites.net/`.