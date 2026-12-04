
pipeline {
    agent any

    triggers {
        pollSCM('H/2 * * * *')
    }

    stages {

        // Stage 1: Checkout
        stage('Checkout') {
            steps {
                echo 'Checking out source code from GitHub...'

                git branch: 'b1',
                    url: 'https://github.com/chauhanabhinav434/jenkinsassignment.git'

                echo 'GitHub source code checkout completed.'
            }
        }

        // Stage 2: Build
        stage('Build') {
            steps {
                echo 'Building Docker image...'

                sh 'docker build -t jenkinsassignment:latest .'

                echo 'Docker image built successfully.'
            }
        }

        // Stage 3: Test
        stage('Test') {
            steps {
                echo 'Testing Python application...'

                sh 'docker run --rm jenkinsassignment:latest'

                echo 'Python application test completed successfully.'
            }
        }

        // Stage 4: Deploy
        stage('Deploy') {
            steps {
                echo 'Deploying application...'

                sh '''
                    docker rm -f jenkinsassignment-app || true
                    docker run -d --name jenkinsassignment-app jenkinsassignment:latest
                '''

                echo 'Application deployed successfully.'
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Jenkins CI/CD Pipeline completed!'
        }

        failure {
            echo 'FAILURE: Jenkins CI/CD Pipeline failed!'
        }

        always {
            echo 'Jenkins Pipeline execution finished.'
        }
    }
}
