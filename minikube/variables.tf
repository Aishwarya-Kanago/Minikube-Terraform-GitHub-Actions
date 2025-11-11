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

variable "kubeconfig_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "/var/lib/jenkins/.kube/config"
}