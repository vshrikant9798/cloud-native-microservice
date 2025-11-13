pipeline {
    agent any

    environment {
        AWS_REGION = 'ap-south-1'
        ECR_REPO = 'bookstore'
        ECR_URI = "12345678901233.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO}"
        AWS_CREDENTIALS = credentials('aws-jenkins') // add your AWS creds in Jenkins
    }

    stages {
        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/<your-repo>/cloud-native-microservice.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                dir('app/backend') {
                    script {
                        sh "docker build -t ${ECR_URI}:latest ."
                    }
                }
            }
        }

        stage('Login & Push to ECR') {
            steps {
                script {
                    sh '''
                    aws ecr get-login-password --region ${AWS_REGION} | docker login --username AWS --password-stdin ${ECR_URI}
                    docker push ${ECR_URI}:latest
                    '''
                }
            }
        }

        stage('Terraform Init & Apply') {
            steps {
                dir('infra') {
                    script {
                        sh '''
                        terraform init -input=false
                        terraform apply -auto-approve
                        '''
                    }
                }
            }
        }

        stage('Deploy to EKS') {
            steps {
                script {
                    sh '''
                    aws eks update-kubeconfig --region ${AWS_REGION} --name bookstore-cluster
                    kubectl apply -f k8s/namespace.yaml
                    kubectl apply -f k8s/
                    '''
                }
            }
        }

        stage('Verify Deployment') {
            steps {
                script {
                    sh "kubectl get pods -n bookstore"
                    sh "kubectl get svc -n bookstore"
                }
            }
        }
    }

    post {
        success {
            echo '✅ Deployment Successful!'
        }
        failure {
            echo '❌ Deployment Failed!'
        }
    }
}
