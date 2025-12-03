locals {
  service_blueprint_identifier = "service"
}

resource "port-labs_blueprint" "service" {
  identifier  = local.service_blueprint_identifier
  title       = "Service"
  icon        = "Microservice"
  description = "Represents a deployable service managed via Git as source of truth"

  properties = {
    identifier = {
      title       = "Identifier"
      type        = "string"
      required    = true
      description = "Unique identifier for the service"
    }
    name = {
      title       = "Name"
      type        = "string"
      required    = true
      description = "Human readable name of the service"
    }
    description = {
      title       = "Description"
      type        = "string"
      required    = false
      description = "Short description of the service"
    }
    owner = {
      title       = "Owner"
      type        = "string"
      required    = false
      description = "Team or individual that owns the service"
    }
    lifecycle = {
      title       = "Lifecycle"
      type        = "string"
      required    = true
      enum        = ["experimental", "active", "deprecated"]
      description = "Current lifecycle state of the service"
    }
    tier = {
      title       = "Tier"
      type        = "string"
      required    = true
      enum        = ["critical", "high", "medium", "low"]
      description = "Operational criticality tier"
    }
    repo_url = {
      title       = "Repository URL"
      type        = "string"
      required    = true
      format      = "url"
      description = "URL to the service source repository"
    }
    language = {
      title       = "Language"
      type        = "string"
      required    = true
      enum        = ["node", "python", "go", "java", "other"]
      description = "Primary implementation language"
    }
    runtime = {
      title       = "Runtime"
      type        = "string"
      required    = true
      description = "Execution runtime (e.g. kubernetes, cloud-run, ecs)"
    }
  }
}
