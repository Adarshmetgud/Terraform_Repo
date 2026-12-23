variable "filename" {
  type = string
}

variable "content" {
  type = string
}

resource "local_file" "jenkins_file" {
  filename = var.filename
  content  = var.content
}
