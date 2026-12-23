terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.9.1"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.9.1"
    }
  }
}

locals {
  filename = "from-jenkins.txt"
  content  = "test 123"
}

data "local_file" "config" {
  filename = "${path.module}/cm.yaml"
}

resource "local_file" "copy" {
  filename = "${path.module}/cm-copy.yaml"
  content  = data.local_file.config.content
}

resource "random_uuid" "test" {
}

resource "random_password" "password" {
  length  = 16
  special = true
}

resource "local_file" "note" {
  filename = "${path.module}/${local.filename}"
  content  = "${local.content} ${random_uuid.test.result}\n"
}

output "uuidval" {
  value = random_uuid.test.result
}

output "pwd" {
  value     = random_password.password.result
  sensitive = true
}
