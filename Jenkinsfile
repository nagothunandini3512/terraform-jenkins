// ============================================================================
// Auto-Generated Jenkinsfile by Self-Service CI/CD PaaS (Config v1)
// Command Templates: inline-commands.json (Direct Inline CLI Execution)
// Pipeline: test-infra (test_infra) | Mode: SingleBranch | Branch: main
// ============================================================================

pipeline {
  agent any

  options {
    timestamps()
    disableConcurrentBuilds()
    timeout(time: 60, unit: 'MINUTES')
  }

  environment {
    PIPELINE_NAME = "test-infra"
    PIPELINE_MODE = "SingleBranch"
    TARGET_BRANCH = "main"
    INFRA_PROVIDER = "Terraform"
    AWS_CREDENTIALS_ID = "test-infra-aws-creds"
    AWS_DEFAULT_REGION = "ap-south-1"
    AWS_REGION = "ap-south-1"
  }

  stages {
    // Branch Stage for "main"
    stage('Source Control') {
      steps {
        // Step: Git Repository Checkout (GitCheckout)
        sh 'git clone --branch main https://github.com/nagothunandini3512/terraform-jenkins.git'
      }
    }

    // Branch Stage for "main"
    stage('Terraform Init & Validate') {
      environment {
        AWS_DEFAULT_REGION = 'ap-south-1'
        AWS_REGION = 'ap-south-1'
      }
      steps {
        // Step: Terraform Init (TerraformInit)
        withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: "${AWS_CREDENTIALS_ID}", accessKeyVariable: 'AWS_ACCESS_KEY_ID', secretKeyVariable: 'AWS_SECRET_ACCESS_KEY']]) {
          sh 'terraform -chdir=terraform-ec2-project/terraform-ec2-project/terraform/dev init'
        }
      }
    }
  }

  post {
    always {
      echo "Completed test-infra on branch main (Config v1)"
    }
  }
}