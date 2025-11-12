# Cloud-Native Microservice DevOps Project

## Overview
A full DevOps pipeline using Jenkins, Terraform, Docker, and Kubernetes (EKS) on AWS (region: ap-south-1).

## What is included
- Sample Node.js backend (app/backend)
- Simple frontend (app/frontend)
- Terraform infra modules (infra/)
- Kubernetes manifests (k8s/)
- Jenkinsfile for CI/CD pipeline

## Quickstart (local testing)
Build and run backend locally:
```
cd app/backend
docker build -t bookstore-backend .
docker run -p 8080:8080 bookstore-backend
```

Build frontend locally:
```
cd app/frontend
docker build -t bookstore-frontend .
docker run -p 8080:80 bookstore-frontend
```

## Deploy Flow (high level)
1. Create an ECR repository (Terraform will create one).
2. Ensure Jenkins has AWS credentials (access + secret) configured as `aws-jenkins`.
3. Configure Jenkins node with Docker and AWS CLI.
4. Run the Jenkins pipeline (it builds image, pushes to ECR, runs terraform, and deploys to EKS).

## Notes & TODOs (you must update these)
- Replace `<AWS_ACCOUNT_ID>` in `k8s/deployment.yaml` with your AWS account id.
- Update Git repo URL in `Jenkinsfile`.
- The Terraform EKS resources provided are simplified examples; for production use the official AWS EKS module or eksctl.
- Configure IAM roles and policies for EKS cluster and node group before running Terraform.
