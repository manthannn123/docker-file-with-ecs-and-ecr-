## 🚀 Prerequisites

Before you begin, make sure you have:

✔ AWS CLI installed and configured with your credentials  
✔ Docker installed on your local machine or EC2 instance  
✔ An AWS ECR repository created  
✔ An ECS cluster (EC2 launch type) already configured

---

## How to Build & Push Docker Image

### Build the Docker image

```bash
docker build -t static_website .

aws ecr get-login-password --region ap-south-1 \
  | docker login --username AWS --password-stdin 763209687868.dkr.ecr.ap-south-1.amazonaws.com/static_website

## Tag the Docker Image for ECR

docker tag static_website:latest 763209687868.dkr.ecr.ap-south-1.amazonaws.com/static_website

##Push the Image to ECR
docker push 763209687868.dkr.ecr.ap-south-1.amazonaws.com/static_website

## Run the Image Locally

docker run -d -p 80:80 static_website



```

=======

# docker-file-with-ecs-and-ecr-

This is an project which uses docker file and uploads to ecr and ecs
65f51609973ec41cfe3d3898ac198d4688c0a90c
