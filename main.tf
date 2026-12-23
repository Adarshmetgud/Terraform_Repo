variable "filename" {
  type    = string
  default = "jenkins-output.txt"
}

variable "content" {
  type    = string
  default = "Hello from Jenkins"
}

resource "local_file" "jenkins_file" {
  filename = var.filename
  content  = var.content
}
