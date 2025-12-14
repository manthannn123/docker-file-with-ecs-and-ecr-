resource "aws_ecr_repository" "staticweb" {
  name = "staticweb"

}
resource "aws_ecr_repository" "website" {
  name = "static_website"

  image_scanning_configuration {
    scan_on_push = true
  }
  tags = {
    Name = "static_website"
  }

}

resource "aws_ecs_cluster" "example" {
  name = "ecs_cluster"

}
