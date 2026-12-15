resource "null_resource" "demo" {
  provisioner "local-exec" {
    command = "echo \"Hello world from $Name\""
    environment = {
      Name = "juned"
    }
  }

  # Re-run only when an input changes. timestamp() here made every plan show a replace, so
  # nothing ever looked in sync and every apply looked like drift.
  triggers = {
    stack_name  = var.stack_name
    environment = var.environment
  }
}