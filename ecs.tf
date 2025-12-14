resource "aws_ecs_service" "staticweb_service" {
  name            = "staticweb_service"
  cluster         = aws_ecs_cluster.example.id
  task_definition = aws_ecs_task_definition.staticweb_task.arn
  desired_count   = 1
  launch_type     = "EC2"

}




resource "aws_ecs_task_definition" "staticweb_task" {
  family                   = "staticweb_task"
  requires_compatibilities = ["EC2"]
  network_mode             = "bridge"
  cpu                      = "256"
  memory                   = "512"

  container_definitions = jsonencode(
    [
      {
        name : "staticweb",
        image : "${aws_ecr_repository.staticweb.repository_url}:latest",
        essentail : true,
        portMapping = [
          {
            "containerPort" : 80,
            "hostPort" : 80
          }
        ]
      }
  ])

}


