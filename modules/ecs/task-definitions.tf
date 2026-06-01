# =========================
# FLASK TASK DEFINITION
# =========================
resource "aws_ecs_task_definition" "flask" {
  family                   = "flask-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 256
  memory                   = 512
  execution_role_arn       = aws_iam_role.ecs_task_execution.arn

  container_definitions = jsonencode([
    {
      name  = "flask"
      image = var.flask_repo_url
      portMappings = [
        {
          containerPort = 5000
        }
      ]
    }
  ])
}

# =========================
# EXPRESS TASK DEFINITION
# =========================
resource "aws_ecs_task_definition" "express" {
  family                   = "express-task"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 256
  memory                   = 512
  execution_role_arn       = aws_iam_role.ecs_task_execution.arn

  container_definitions = jsonencode([
    {
      name  = "express"
      image = var.express_repo_url
      portMappings = [
        {
          containerPort = 3000
        }
      ]
    }
  ])
}