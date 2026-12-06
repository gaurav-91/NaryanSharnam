# Read-only lookup: asks AWS "who am I authenticated as?". Creates nothing.
data "aws_caller_identity" "current" {}