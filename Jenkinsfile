@Library('b14') _

pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                script {
                    mavenPipeline()
                }
            }
        }
    }
}
