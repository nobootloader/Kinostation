
variable "app_name" {
  type    = string
  default = "kinostation"
}

variable "environment" {
  type    = string
  default = "production"
}

variable "github_repo" {
  type    = string
  default = "https://github.com/nobootloader/Kinostation"
}

variable "branch" {
  type    = string
  default = "main"
}
variable "database_url" {
  type      = string
  sensitive = true
  default   = "example.com"
}

variable "react_app_tmdb_api_key" {
  description = "TMDB API key"
  type        = string
  sensitive   = true
}

variable "database_connection_string" {
  description = "postgresql database connection string"
  type        = string
  sensitive   = true
}
variable "prefix" {
  description = "Service prefix for resources"
  default     = "kinostation"
}
