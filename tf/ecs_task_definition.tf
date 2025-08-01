resource "aws_ecs_task_definition" "web_service" {
  family = "service"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "1024"
  network_mode             = "awsvpc"
  
  container_definitions = jsonencode([
    {
      name      = "Webservice"
      image     = "szczensnypl/cloud-programming"
      essential = true
      portMappings = [
        {
          containerPort = 8503
          hostPort      = 8503
        }
      ]
    }
  ])

}