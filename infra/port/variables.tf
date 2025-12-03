variable "port_client_id" {
  description = "Port client ID for authentication"
  type        = string
  sensitive   = true
}

variable "port_client_secret" {
  description = "Port client secret for authentication"
  type        = string
  sensitive   = true
}

variable "port_base_url" {
  description = "Base URL for the Port API"
  type        = string
  default     = "https://api.getport.io"
}

variable "environment" {
  description = "Deployment environment (e.g. dev or prod)"
  type        = string
}
