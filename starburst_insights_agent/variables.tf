variable "helm_config" {
  description = "Helm provider config for the airflow."
  type        = any
  default     = {}
}

variable "kubernetes_namespace" {
  description = "Kubernetes Namespace name"
  type        = string
}

variable "create_kubernetes_namespace" {
  description = "Should the module create the namespace"
  type        = bool
  default     = true
}

variable "addon_context" {
  description = "Input configuration for the addon"
  type = object({
    aws_region_name                 = string
    starburst_insights_db_host_name = string
    starburst_insights_db_name      = string
    starburst_insights_db_user_name = string
    starburst_insights_db_password  = string
  })
}
