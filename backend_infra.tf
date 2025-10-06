resource "aws_s3_bucket" "my_bucket" {
  bucket = var.aws_s3_bucket_name
  
  tags = {
    Name        = var.aws_s3_bucket_name
    Environment = "dev"    
  }
}

resource "aws_dynamodb_table" "my_dynamo_table" {
  name         = var.aws_dynamodb_table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = var.aws_dynamodb_table_name
    Environment = "dev"
  }
  
}