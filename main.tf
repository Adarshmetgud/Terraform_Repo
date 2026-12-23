resource "local_file" "jenkins_file" {
  filename = "${path.module}/jenkins-output.txt"
  content  = "Terraform integrated with Jenkins successfully"
}
