properties([
    parameters([
        string(
            defaultValue: 'dev',
            name: 'Environment',
            description: 'Environment tfvars file to use'
        ),
        choice(
            choices: ['plan', 'apply', 'destroy'],
            name: 'Terraform_Action',
            description: 'Terraform action to perform'
        )
    ])
])

pipeline {
    agent any

    stages {
        stage('Preparing') {
            steps {
                sh 'echo "Preparing Minikube Terraform pipeline..."'
            }
        }

        stage('Git Pulling') {
            steps {
                git branch: 'main', url: 'https://github.com/Aishwarya-Kanago/Minikube-Terraform-GitHub-Actions.git'
            }
        }

        stage('Init') {
            steps {
                dir('minikube') {
                    sh 'terraform init'
                }
            }
        }

        stage('Validate') {
            steps {
                dir('minikube') {
                    sh 'terraform validate'
                }
            }
        }

        stage('Action') {
            steps {
                dir('minikube') {
                    script {
                        if (params.Terraform_Action == 'plan') {
                            sh "terraform plan -var-file=${params.Environment}.tfvars"
                        } else if (params.Terraform_Action == 'apply') {
                            sh "terraform apply -var-file=${params.Environment}.tfvars -auto-approve"
                        } else if (params.Terraform_Action == 'destroy') {
                            sh "terraform destroy -var-file=${params.Environment}.tfvars -auto-approve"
                        } else {
                            error "Invalid Terraform_Action value: ${params.Terraform_Action}"
                        }
                    }
                }
            }
        }
    }
}
