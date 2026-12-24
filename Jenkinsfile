
pipeline {
    agent none

    options {
        skipDefaultCheckout(true)
        timestamps()
    }

    environment {
        GIT_REPO_URL = 'https://github.com/YOUR_GITHUB_USERNAME/company-website.git'
        GIT_BRANCH = 'main'

        DOCKERHUB_REPO = 'YOUR_DOCKERHUB_USERNAME/company-website'

        DOCKERHUB_CREDENTIALS_ID = 'dockerhub-credentials'

        DEPLOY_SERVER = 'YOUR_DEPLOYMENT_SERVER_PUBLIC_IP'
        DEPLOY_USER = 'ubuntu'
        DEPLOY_SSH_CREDENTIALS_ID = 'deployment-server-ssh'

        APP_NAME = 'company-website'
    }

    stages {

        stage('Checkout Source Code') {
            agent {
                label 'build-server'
            }

            steps {
                cleanWs()

                git branch: "${GIT_BRANCH}",
                    url: "${GIT_REPO_URL}"

                echo 'Source code downloaded successfully.'
            }
        }

        stage('Build Docker Image') {
            agent {
                label 'build-server'
            }

            steps {
                script {
                    env.IMAGE_TAG = "${BUILD_NUMBER}"
                }

                sh '''
                    docker build \
                    -t ${DOCKERHUB_REPO}:${IMAGE_TAG} \
                    -t ${DOCKERHUB_REPO}:latest .
                '''

                echo 'Docker image built successfully.'
            }
        }

        stage('Login and Push to Docker Hub') {
            agent {
                label 'build-server'
            }

            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: "${DOCKERHUB_CREDENTIALS_ID}",
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    sh '''
                        set +x

                        echo "$DOCKER_PASSWORD" | docker login \
                        -u "$DOCKER_USER" \
                        --password-stdin

                        docker push ${DOCKERHUB_REPO}:${IMAGE_TAG}

                        docker push ${DOCKERHUB_REPO}:latest

                        docker logout
                    '''
                }

                echo 'Docker image pushed to Docker Hub.'
            }
        }

        stage('Deploy Application') {
            agent {
                label 'build-server'
            }

            steps {
                sshagent(credentials: [
                    "${DEPLOY_SSH_CREDENTIALS_ID}"
                ]) {
                    sh '''
                        set -eu

                        ssh -o BatchMode=yes \
                        ${DEPLOY_USER}@${DEPLOY_SERVER} \
                        "docker pull ${DOCKERHUB_REPO}:${IMAGE_TAG} &&
                         docker rm -f ${APP_NAME} || true"
                    '''

                    sh '''
                        set -eu

                        ssh -o BatchMode=yes \
                        ${DEPLOY_USER}@${DEPLOY_SERVER} \
                        "docker run -d \
                         --name ${APP_NAME} \
                         --restart unless-stopped \
                         -p 9090:80 \
                         ${DOCKERHUB_REPO}:${IMAGE_TAG}"
                    '''

                    sh '''
                        set -eu

                        ssh -o BatchMode=yes \
                        ${DEPLOY_USER}@${DEPLOY_SERVER} \
                        "for i in \$(seq 1 15); do
                            if curl -fsS http://localhost:9090/ > /dev/null; then
                                echo 'Application deployment verified.'
                                exit 0
                            fi
                            sleep 2
                         done

                         echo 'Application verification failed.'
                         docker logs ${APP_NAME}
                         exit 1"
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Company Website CI/CD Pipeline Completed Successfully.'
            echo 'Application deployed on port 9090.'
        }

        failure {
            echo 'Company Website CI/CD Pipeline Failed.'
            echo 'Check Jenkins console output for errors.'
        }
    }
}
