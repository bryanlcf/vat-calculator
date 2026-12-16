pipeline{
 environment {
        registry = "agray998/vatcal"
        registryCredentials = "dockerhub_id"
        dockerImage = ""
    }
    agent any
        stages {
            stage('Build Docker Image') {
                steps{
                    script {
                        dockerImage = docker.build(registry)
                    }
                }
            }

            stage('Scan with Grype') {
               steps {
                   grype scanDest: "docker:${registry}:${BUILD_NUMBER}", repName: "scanResult.txt", autoInstall: true
               }
            }

            stage("Push to Docker Hub") {
                steps {
                    script {
                        docker.withRegistry('', registryCredentials) {
                            dockerImage.push("${env.BUILD_NUMBER}")
                            dockerImage.push("latest")
                        }
                    }
                }
            }

            stage("Clean up") {
                steps {
                    script {
                        sh 'docker image prune --all --force --filter "until=48h"'
                    }
                }
            }
        }
        post {
        always {
            recordIssues(
                qualityGates: [
                    [criticality: 'FAILURE', integerThreshold: 30, threshold: 30.0, type: 'TOTAL_HIGH'], 
                    [criticality: 'FAILURE', integerThreshold: 5, threshold: 5.0, type: 'NEW']
                    ], 
                    sourceCodeRetention: 'LAST_BUILD', 
                    tools: [grype()]
            )
        }
    }
}
