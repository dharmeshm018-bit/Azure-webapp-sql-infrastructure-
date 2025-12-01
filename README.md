# Azure Intermediate Project — Web App with Azure SQL Database

**Project:** Deploy a 3-tier web application on Azure (Intermediate level)

**Components**
- Azure App Service (Web App) — hosts the web application
- Azure SQL Database — relational datastore
- Storage Account — for blobs (e.g., file uploads)
- Application Insights — monitoring and telemetry
- Resource Group and App Service Plan

**What you get**
- ARM template (`arm_template.json`) to provision resources
- `deploy.sh` — Azure CLI deployment script
- `sample_app/` — a small placeholder app and instructions
- `README.md` — this file
- `env.example` — environment variables for app configuration

---

## How to use (quick)
1. Install and sign in to Azure CLI.
2. Edit variables in `deploy.sh` (subscription, resource group, location).
3. Run: `bash deploy.sh`
4. After deployment, update the web app connection string with the Azure SQL connection string shown in outputs.
5. Deploy your app (instructions in `sample_app/README.md`).

---

## Files included
- arm_template.json
- deploy.sh
- env.example
- sample_app/README.md
