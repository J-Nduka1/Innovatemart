# Create the IAM user
resource "aws_iam_user" "bedrock_dev" {
  name = "BedrockDeveloper"
}

# Create a read-only policy for this project
resource "aws_iam_policy" "bedrock_dev_readonly" {
  name        = "BedrockDeveloperReadOnlyPolicy"
  description = "Read-only permissions for Project Bedrock"
  policy      = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "eks:Describe*",
          "eks:List*",
          "ec2:Describe*",
          "rds:Describe*",
          "dynamodb:List*",
          "dynamodb:Describe*",
          "elasticache:Describe*",
          "elasticache:List*",
          "logs:Describe*",
          "logs:Get*",
          "logs:List*",
          "logs:FilterLogEvents"
        ]
        Resource = "*"
      }
    ]
  })
}

# Attach the policy to the IAM user
resource "aws_iam_user_policy_attachment" "attach_readonly" {
  user       = aws_iam_user.bedrock_dev.name
  policy_arn = aws_iam_policy.bedrock_dev_readonly.arn
}
