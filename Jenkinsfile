pipeline {
    agent any

    stages {

        stage('Clone Source Code') {
            steps {
                echo 'Source code checkout from GitHub'
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                sh 'npm install'
            }
        }

        stage('Build Application') {
            steps {
                sh 'npm run build'
            }
        }

        stage('Run Tests') {
            steps {
                sh 'npm test -- --runInBand'
            }
        }

        stage('Package Application') {
            steps {
                sh 'tar -czf cartforge-artifact.tar.gz dist/'
            }
        }

        stage('Deliver Artifact') {
            steps {
                archiveArtifacts artifacts: 'cartforge-artifact.tar.gz',
                                 fingerprint: true
            }
        }
    }
}
