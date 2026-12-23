pipeline {
  agent any
  options {
    disableConcurrentBuilds()
  }
  environment {
    TF_IN_AUTOMATION = 'true'
  }
  stages {
    stage('Init') {
      steps { sh 'terraform init -input=false -no-color' }
    }
    stage('Format and Validate') {
      steps {
        sh 'terraform fmt -check -no-color'
        sh 'terraform validate -no-color'
      }
    }
    stage('Plan') {
      steps { sh 'terraform plan -input=false -no-color -out=tfplan' }
    }
    stage('Approve Apply') {
      steps { input message: 'Apply this plan?', ok: 'Apply' }
    }
    stage('Apply') {
      steps { sh 'terraform apply -input=false -no-color tfplan' }
    }
    stage('Output') {
      steps {
        sh 'terraform output -no-color'
        sh 'terraform state list'
      }
    }
    stage('Plan Destroy') {
      steps { sh 'terraform plan -destroy -input=false -no-color -out=destroy.tfplan' }
    }
    stage('Approve Destroy') {
      steps { input message: 'Destroy everything?', ok: 'Destroy' }
    }
    stage('Destroy') {
      steps {
        sh 'terraform apply -input=false -no-color destroy.tfplan'
        sh 'terraform state list'
      }
    }
  }
  post {
    cleanup {
      sh 'rm -f tfplan destroy.tfplan'
    }
  }
}
