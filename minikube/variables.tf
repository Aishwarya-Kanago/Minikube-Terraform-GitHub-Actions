variable "namespace" {
  description = "Kubernetes namespace for the app"
  type        = string
  default     = "demo"
}

variable "replicas" {
  description = "Number of nginx pods"
  type        = number
  default     = 1
}
