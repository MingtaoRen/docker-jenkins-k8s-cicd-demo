pipeline {
  agent any

  environment {
    IMAGE_NAME = "demo-web"
    REGISTRY = "registry.example.com/ops"
    K8S_NAMESPACE = "ops-demo"
  }

  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Build Image') { steps { sh 'docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .' } }
    stage('Tag Image') { steps { sh 'docker tag ${IMAGE_NAME}:${BUILD_NUMBER} ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}' } }
    stage('Push Image') { steps { sh 'docker push ${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}' } }
    stage('Deploy to Kubernetes') {
      steps {
        sh 'kubectl -n ${K8S_NAMESPACE} set image deployment/demo-web demo-web=${REGISTRY}/${IMAGE_NAME}:${BUILD_NUMBER}'
      }
    }
  }
}
