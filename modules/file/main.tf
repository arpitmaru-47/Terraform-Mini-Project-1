resource "local_file" "this" {
  filename = "${var.environment}.txt"

  content = <<EOF
Company     : ${var.company}
Environment : ${upper(var.environment)}
Owner       : ${var.owner}
EOF
}
