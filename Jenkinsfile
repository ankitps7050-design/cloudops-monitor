pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    parameters {
        string(name: 'AWS_HOST', defaultValue: '13.232.180.28',
               description: 'AWS EC2 public IP')
    }

    environment {
        DJANGO_SECRET_KEY = credentials('django-secret-key')
        IMAGE_NAME = 'cloudops-monitor:v1'
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t "$IMAGE_NAME" .'
            }
        }

        stage('Test') {
            steps {
                sh 'docker run --rm -e DJANGO_SECRET_KEY "$IMAGE_NAME" python manage.py test'
            }
        }

        stage('Transfer Image to AWS') {
            steps {
                sshagent(credentials: ['aws-ssh-key']) {
                    sh '''
                        docker save "$IMAGE_NAME" | gzip > cloudops-image.tar.gz

                        scp -o BatchMode=yes \
                            -o StrictHostKeyChecking=yes \
                            cloudops-image.tar.gz \
                            ubuntu@"$AWS_HOST":/home/ubuntu/
                    '''
                }
            }
        }

        stage('Deploy to AWS') {
            steps {
                sshagent(credentials: ['aws-ssh-key']) {
                    sh '''
                        ssh -o BatchMode=yes \
                            -o StrictHostKeyChecking=yes \
                            ubuntu@"$AWS_HOST" '
                                set -e
                                cd ~/cloudops-monitor
                                docker load -i ~/cloudops-image.tar.gz
                                docker compose up -d --no-build
                                rm -f ~/cloudops-image.tar.gz
                            '
                    '''
                }
            }
        }

        stage('AWS Health Check') {
            steps {
                sshagent(credentials: ['aws-ssh-key']) {
                    sh '''
                        ssh -o BatchMode=yes \
                            -o StrictHostKeyChecking=yes \
                            ubuntu@"$AWS_HOST" \
                            "curl -f --retry 10 --retry-all-errors --retry-delay 3 http://127.0.0.1:8000/health/"
                    '''
                }
            }
        }
    }

    post {
        always {
            sh 'rm -f cloudops-image.tar.gz'
        }
        success {
            echo 'AWS deployment successful!'
        }
        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}
