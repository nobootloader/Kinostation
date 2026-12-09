name: Azure Static Web Apps CI/CD

on:
  push:
    branches:
      - main

  pull_request:
    types: [opened, synchronize, reopened, closed]
    branches:
      - main

jobs:
  build_and_deploy_job:
    if: github.event_name == 'push' || (github.event_name == 'pull_request' && github.event.action != 'closed')

    runs-on: ubuntu-latest
    name: Build and Deploy

    steps:
      - uses: actions/checkout@v6
        with:
          submodules: true

      - name: Build And Deploy
        id: builddeploy
        uses: Azure/static-web-apps-deploy@v1

        with:
          azure_static_web_apps_api_token: $${{ secrets.${api_token_var} }}
          repo_token: $${{ secrets.GITHUB_TOKEN }}
          action: "upload"

          app_location: "${app_location}"
          api_location: "${api_location}"
          output_location: "${output_location}"
          app_build_command: "npm run build"

        env:
          %{ for secret_name in app_secret_names ~}
                    ${secret_name}: $${{ secrets.${secret_name} }}
          %{ endfor ~}

  close_pull_request_job:
    if: github.event_name == 'pull_request' && github.event.action == 'closed'

    runs-on: ubuntu-latest
    name: Close Pull Request Job

    steps:
      - name: Close Pull Request
        id: closepullrequest
        uses: Azure/static-web-apps-deploy@v1

        with:
          azure_static_web_apps_api_token: $${{ secrets.${api_token_var} }}
          action: "close"