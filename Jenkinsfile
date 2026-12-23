pipeline {
    agent any

    parameters {
        string(name: 'FILE_NAME', defaultValue: 'jenkins-output.txt', description: 'File name')
        string(name: 'FILE_CONTENT', defaultValue: 'Hello from Jenkins', description: 'File content')
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform init -input=false'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh '''
                terraform plan -out=tfplan \
                -var="filename=${FILE_NAME}" \
                -var="content=${FILE_CONTENT}"
                '''
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -auto-approve tfplan'
            }
        }

        stage('Verify') {
            steps {
                sh 'cat "$FILE_NAME"'
                sh 'terraform output'
            }
        }

        stage('Terraform Destroy') {
            steps {
                sh '''
                terraform destroy -auto-approve \
                -var="filename=${FILE_NAME}" \
                -var="content=${FILE_CONTENT}"
                '''
            }
        }
    }
}
