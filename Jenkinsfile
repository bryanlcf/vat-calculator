pipeline {
    agent any
    environment {
        awsCreds            = 'aws_credentials'
        dockerCreds         = credentials('dockerhub_login') // exposes dockerCreds_USR / dockerCreds_PSW
        registry            = "${dockerCreds_USR}/vatcal"
        registryCredentials = "dockerhub_login"
        dockerImage         = "" // set later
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
        stage('Push Image') {
            steps {
                script {
                    docker.withRegistry("", registryCredentials) {
                        dockerImage.push("${env.BUILD_NUMBER}")
                        dockerImage.push("latest")
                    }
                }
            }
        }
        stage('Clean Up') {
            steps {
                sh "docker image prune --all --force --filter 'until=48h'"
            }
        }
        stage('Provision Server') {
            steps {
                script {
                    withCredentials([file(credentialsId: awsCreds, variable: 'AWS_CREDENTIALS')]) {
                        sh 'rm -f credentials || true'
                        sh 'ln -s "$AWS_CREDENTIALS" credentials'
                        #sh 'echo "creds_file = \\"credentials\\"" > terraform.tfvars'
                        sh 'echo \'creds_file = "credentials"\' >> terraform.tfvars' 
                        sh 'terraform init'
                        sh 'terraform apply --auto-approve'
                    }
                }
            }
        }
    }
}
