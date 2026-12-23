pipeline {
    agent any

    parameters {
        string(name: 'FILE_NAME', defaultValue: 'adarsh.txt')
        string(name: 'FILE_CONTENT', defaultValue: 'Terraform from Jenkins')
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
                terraform plan -input=false -out=tfplan \
                -var="filename=${FILE_NAME}" \
                -var="content=${FILE_CONTENT}"
                '''
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -input=false -auto-approve tfplan'
            }
        }

        stage('Verify') {
            steps {
                sh 'cat "$FILE_NAME"'
                sh 'terraform state list'
            }
        }

        stage('Terraform Destroy') {
            steps {
                sh '''
                terraform destroy -input=false -auto-approve \
                -var="filename=${FILE_NAME}" \
                -var="content=${FILE_CONTENT}"
                '''
            }
        }
    }
}
