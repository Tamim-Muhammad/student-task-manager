terraform {
  required_version = ">= 1.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "jenkins_test" {
  content  = "Terraform ran from Jenkins for student-task-manager."
  filename = "${path.module}/terraform-output.txt"
}