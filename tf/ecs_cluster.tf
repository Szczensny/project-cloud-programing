resource "aws_ecs_cluster" "ecs_cluster" {
  name = "cloud-programming"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }
}
