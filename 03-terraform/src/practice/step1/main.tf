resource "aws_s3_bucket" "tf_test" {
  bucket = "${var.date}-${var.name}-tf-test"

  tags = {
    Name = "${var.date}-${var.name}-tf-test"
  }
}
