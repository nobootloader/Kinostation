variable "resource_group_name" {
  default = "kinostation"
}
variable "prefix" {
  description = "Service prefix for resources"
  default     = "kinostation"
}

variable "location" {
  default = "francecentral"
}

variable "github_token" {
  description = "Github token for deplayment workflow"
  type        = string
  sensitive   = true
}
variable "github_owner" {
  description = "Github owner for deplayment workflow"
  type        = string
  sensitive   = true
}

variable "react_app_tmdb_api_key" {
  type      = string
  sensitive = true
}
