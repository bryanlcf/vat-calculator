pipeline {
    agent any
    environment {
        dockerCreds         = credentials('dockerhub_login') // exposes dockerCreds_USR / dockerCreds_PSW
        registry            = "${dockerCreds_USR}/vatcal"
        registryCredentials = "dockerhub_login"
        dockerImage         = "" // will be set later
    }
    stages {
        stage('Run Tests') {
            steps {
                sh 'npm install'
                sh 'npm test'
            }
        }
        stage('Build Image') {
            steps {
                script {
                    dockerImage = docker.build(registry)
                }
            }
        }
    }
}

