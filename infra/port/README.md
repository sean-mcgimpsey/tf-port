# Port Terraform setup

This directory contains the Terraform configuration for managing Port as infrastructure-as-code. The goal is to keep the service catalog in Port aligned with Git as the source of truth.

## Prerequisites
- Terraform >= 1.5
- Port machine user credentials (client ID and client secret)
- Access to your Port environment (SaaS base URL by default)

## Configuration
Provider credentials are supplied via variables:

- `port_client_id` (sensitive)
- `port_client_secret` (sensitive)
- `port_base_url` (defaults to `https://api.getport.io`)
- `environment` (dev/prod identifier)

Set them as environment variables for convenience:

```bash
export TF_VAR_port_client_id="<client_id>"
export TF_VAR_port_client_secret="<client_secret>"
export TF_VAR_port_base_url="https://api.getport.io" # optional
```

Each environment has a matching `env/<env>.tfvars` file that sets the `environment` variable. You can add additional environment-specific settings there if needed.

## Running Terraform
From this directory:

1. Initialize providers and the backend (local state by default):

   ```bash
   terraform init
   ```

2. Plan for a specific environment:

   ```bash
   terraform plan -var-file=env/dev.tfvars
   # or for prod
   terraform plan -var-file=env/prod.tfvars
   ```

3. Apply the configuration:

   ```bash
   terraform apply -var-file=env/dev.tfvars
   ```

4. Destroy (if ever needed):

   ```bash
   terraform destroy -var-file=env/dev.tfvars
   ```

> Tip: You can also use Terraform workspaces instead of separate `tfvars` files if preferred.

## Managed resources
- **Service blueprint**: Defined in `main.tf` using the Port provider. It declares the `service` blueprint with required properties for services managed via Git.

The blueprint properties include:
- `identifier` (string, required)
- `name` (string, required)
- `description` (string, optional)
- `owner` (string, optional)
- `lifecycle` (enum: experimental, active, deprecated)
- `tier` (enum: critical, high, medium, low)
- `repo_url` (string, required)
- `language` (enum: node, python, go, java, other)
- `runtime` (string, required)

## GitHub GitOps integration
Terraform v2 of the Port provider does not yet expose a resource for configuring the GitHub ingestion integration. Configure it once in the Port UI (or via API) so that Git remains the source of truth.

1. In Port, navigate to **Data sources > Git integrations** and create a new GitHub integration.
2. Point it at the repositories that contain service definitions. Choose the folder pattern `services/**/port.yml` (or repository root if you store files there).
3. Set the ingestion mode to **Override** so changes in Git replace Port entities instead of merging.
4. Map fields from `port.yml` to the `service` blueprint:
   - `identifier` -> blueprint `identifier`
   - `name` or `title` -> blueprint `name`
   - `description` -> blueprint `description`
   - `owner` -> blueprint `owner`
   - `lifecycle` -> blueprint `lifecycle`
   - `tier` -> blueprint `tier`
   - `properties.repo_url` -> blueprint `repo_url`
   - `properties.language` -> blueprint `language`
   - `properties.runtime` -> blueprint `runtime`
5. Enable delete/archival handling so removing `port.yml` removes or archives the corresponding entity.

Once configured, every repository containing `port.yml` will manage one `service` entity.

## Defining services in Git
Service definitions live in `services/<service-name>/port.yml`. Recommended schema:

```yaml
identifier: example-service
name: Example Service
description: Example service for Port GitOps sync
owner: platform-team
lifecycle: active
tier: medium
properties:
  repo_url: https://github.com/my-org/example-service
  language: node
  runtime: kubernetes
```

When the GitHub integration runs, it will create or update the `service` entity in Port using these values. Removing the file will delete/archive the entity depending on the integration settings.

## Example
An example service definition is provided at `services/example-service/port.yml`. After the GitHub integration is connected and Terraform is applied to create the blueprint, the example service should appear automatically in Port.
