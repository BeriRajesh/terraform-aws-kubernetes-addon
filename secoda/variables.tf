variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    api_requests_cpu         = string
    api_requests_memory      = string
    api_limits_cpu           = string
    api_limits_memory        = string
    frontend_requests_cpu    = string
    frontend_requests_memory = string
    frontend_limits_cpu      = string
    frontend_limits_memory   = string
    secoda_affinity_key      = string
    secoda_affinity_value    = string

  })
}
