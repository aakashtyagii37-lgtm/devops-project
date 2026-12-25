terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

variable "student_name" {
  type    = string
  default = "Akash"
}

resource "local_file" "hello" {
  content  = "Hello from Terraform, ${var.student_name}!\n"
  filename = "${path.module}/hello.txt"
}

output "file_path" {
  value = local_file.hello.filename
}