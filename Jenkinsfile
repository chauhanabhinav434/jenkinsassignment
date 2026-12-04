
pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out source code from GitHub...'

                git branch: 'b1',
                    url: 'https://github.com/chauhanabhinav434/jenkinsassignment.git'

                echo 'GitHub source code checkout completed successfully.'
            }
        }

        stage('Build') {
            steps {
                echo 'Building Docker image...'

                bat 'docker build -t jenkinsassignment:latest .'

                echo 'Docker image built successfully.'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing Python application...'

                bat 'docker run --rm jenkinsassignment:latest'

                echo 'Python application test completed successfully.'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying application...'

                bat '''
                    docker rm -f jenkinsassignment-app 2>NUL
                    docker run -d --name jenkinsassignment-app jenkinsassignment:latest
                '''

                echo 'Application deployed successfully.'
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Jenkins CI/CD Pipeline completed successfully!'
        }

        failure {
            echo 'FAILURE: Jenkins CI/CD Pipeline failed!'
        }

        always {
            echo 'Jenkins Pipeline execution finished.'
        }
    }
}
