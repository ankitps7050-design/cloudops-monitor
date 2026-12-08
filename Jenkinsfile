pipeline {
    agent any

    options {
        disableConcurrentBuilds()
    }

    environment {
        DJANGO_SECRET_KEY = credentials('django-secret-key')
    }

    stages {
        stage('Build') {
            steps {
                sh 'docker build -t cloudops-monitor:v1 .'
            }
        }

        stage('Test') {
            steps {
                sh 'docker run --rm -e DJANGO_SECRET_KEY cloudops-monitor:v1 python manage.py test'
            }
        }

        stage('Deploy') {
            steps {
                sh '''
                    set +x
                    umask 077
                    printf 'DJANGO_SECRET_KEY=%s\\n' "$DJANGO_SECRET_KEY" > .env
                    docker compose -p cloudops-monitor up -d --no-build
                '''
            }
        }

        stage('Health Check') {
            steps {
                sh 'curl -f --retry 10 --retry-connrefused --retry-delay 3 http://127.0.0.1:8000/health/'
            }
        }
    }

    post {
        always {
            sh 'rm -f .env'
        }
    }
}
