pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    parameters {
        string(name: 'AWS_HOST',
               defaultValue: '13.232.180.28',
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
                        docker save "$IMAGE_NAME" -o cloudops-image.tar

                        scp cloudops-image.tar ubuntu@"$AWS_HOST":/home/ubuntu/
                    '''
                }
            }
        }

        stage('Load Docker Image') {
            steps {
                sshagent(credentials: ['aws-ssh-key']) {
                    sh '''
                        ssh ubuntu@"$AWS_HOST" "docker load -i ~/cloudops-image.tar && rm ~/cloudops-image.tar"
                    '''
                }
            }
        }

        stage('Ansible Deployment') {
            steps {
                sshagent(credentials: ['aws-ssh-key']) {
                    sh '''
                        ansible-playbook -i ansible/jenkins-inventory.ini ansible/deploy.yml -e "ansible_host=$AWS_HOST"
                    '''
                }
            }
        }

        stage('Ansible Health Check') {
            steps {
                sshagent(credentials: ['aws-ssh-key']) {
                    sh '''
                        ansible-playbook -i ansible/jenkins-inventory.ini ansible/health-check.yml -e "ansible_host=$AWS_HOST"
                    '''
                }
            }
        }
    }

    post {
        always {
            sh 'rm -f cloudops-image.tar'
        }

        success {
            echo 'AWS deployment using Ansible successful!'
        }

        failure {
            echo 'Pipeline failed. Check console output.'
        }
    }
}

