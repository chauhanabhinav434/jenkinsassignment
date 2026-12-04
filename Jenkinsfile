
pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out source code from GitHub...'
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo 'Building Docker image...'
                sh 'docker build -t jenkins-python-demo .'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing Python application...'
                sh 'docker run --rm jenkins-python-demo'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying application...'
                echo 'Docker image built and application executed successfully.'
            }
        }
    }

    post {
        success {
            echo 'Jenkins CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'Jenkins CI/CD Pipeline failed!'
        }
    }
}
