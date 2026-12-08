// ============================================================================
// Auto-Generated Jenkinsfile by Self-Service CI/CD PaaS (Config v4)
// Command Templates: inline-commands.json (Direct Inline CLI Execution)
// Pipeline: infra-pipeline (infra_pipeline) | Mode: SingleBranch | Branch: main
// ============================================================================

pipeline {
  agent {
    kubernetes {
      yaml '''
apiVersion: v1
kind: Pod
spec:
  containers:
    - name: terraform
      image: hashicorp/terraform:1.9
      command:
        - /bin/sh
        - -c
        - "sleep 8640000"
      tty: true
'''
    }
  }

  options {
    timestamps()
    disableConcurrentBuilds()
    timeout(time: 1500, unit: 'MINUTES')
  }

  environment {
    PIPELINE_NAME = "infra-pipeline"
    PIPELINE_MODE = "SingleBranch"
    TARGET_BRANCH = "main"
    INFRA_PROVIDER = "Terraform"
    AWS_CREDENTIALS_ID = "infra-pipeline-aws-creds"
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
        container('terraform') {
          withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: "${AWS_CREDENTIALS_ID}", accessKeyVariable: 'AWS_ACCESS_KEY_ID', secretKeyVariable: 'AWS_SECRET_ACCESS_KEY']]) {
            sh 'terraform -chdir=terraform-ec2-project/terraform-ec2-project/terraform/dev init'
          }
        }
      }
    }

    // Branch Stage for "main"
    stage('Terraform Plan') {
      environment {
        AWS_DEFAULT_REGION = 'ap-south-1'
        AWS_REGION = 'ap-south-1'
      }
      steps {
        // Step: Terraform Plan (TerraformPlan)
        container('terraform') {
          withCredentials([[$class: 'AmazonWebServicesCredentialsBinding', credentialsId: "${AWS_CREDENTIALS_ID}", accessKeyVariable: 'AWS_ACCESS_KEY_ID', secretKeyVariable: 'AWS_SECRET_ACCESS_KEY']]) {
            sh 'terraform -chdir=terraform-ec2-project/terraform-ec2-project/terraform/dev plan -input=false -out=tfplan'
          }
        }
      }
    }

    // Branch Stage for "main"
    stage('Approval') {
      steps {
        // Step: Manual Approval (ManualApproval)
        catchError(buildResult: null, stageResult: 'UNSTABLE') {
          emailext(
            to: 'medajyoshna5@gmail.com',
            subject: "Approval Required - Manual Release Sign-off - ${env.JOB_NAME} #${env.BUILD_NUMBER}",
            mimeType: 'text/html',
            body: """
        <p>Pipeline <b>${env.JOB_NAME}</b> build <b>#${env.BUILD_NUMBER}</b> on branch <b>${env.BRANCH_NAME ?: env.TARGET_BRANCH}</b> requires approval.</p>
        <p>can u please approve this</p>
        <p><a href="${env.BUILD_URL}input/">Review and Approve / Reject</a></p>
      """
          )
        }
        timeout(time: 24, unit: 'HOURS') {
          input(
            message: 'Please review upstream build & security results before proceeding.',
            ok: 'Approve'
          )
        }
      }
    }
  }

  post {
    always {
      echo "Completed infra-pipeline on branch main (Config v4)"
    }
  }
}