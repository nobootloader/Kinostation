resource "neon_project" "app" {
  name      = "${var.prefix}-db"
  org_id    = "org-soft-brook-56981491"
  region_id = "aws-ap-southeast-1"
}

resource "neon_branch" "production" {
  project_id = neon_project.app.id
  name       = "production"
}

resource "neon_endpoint" "production" {
  project_id               = neon_project.app.id
  branch_id                = neon_branch.production.id
  autoscaling_limit_min_cu = 0.25
  autoscaling_limit_max_cu = 1
}
resource "neon_role" "app" {
  project_id = neon_project.app.id
  branch_id  = neon_branch.production.id
  name       = "app"

  depends_on = [neon_endpoint.production]
}

resource "neon_database" "app" {
  branch_id  = neon_branch.production.id
  project_id = neon_project.app.id
  name       = "gex"
  owner_name = neon_role.app.name
}
