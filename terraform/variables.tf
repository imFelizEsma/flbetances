variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
  default     = "Slack-Clone"
}

variable "location" {
  description = "Región de Azure"
  type        = string
  default     = "eastus"
}

variable "acr_name" {
  description = "Nombre del Container Registry"
  type        = string
  default     = "slackclonecrtest123"
}

variable "cluster_name" {
  description = "Nombre del cluster AKS"
  type        = string
  default     = "aks-slack-clone"
}

variable "node_count" {
  description = "Número de nodos para AKS"
  type        = number
  default     = 1
}

variable "subscription_id" {
  description = "ID de la suscripción de Azure"
  type        = string
  default     = "68f91d51-62ae-4456-84c9-97f714b62e69"
}
