# =============================================================================
# STEP 7 · iam.tf · the servers' identity: what they are allowed to do
# ---------- Trust policy: who may use the role ----------
data "aws_iam_policy_document" "ec2_assume" {
  statement {
    actions = ["sts:AssumeRole"] # the action of taking on a role

    principals {
      type        = "Service"             # an AWS service
      identifiers = ["ec2.amazonaws.com"] # the EC2 service's name
    }
  }
}

resource "aws_iam_role" "app" {
  name               = "${local.name_prefix}-app-role" # "<name prefix>-app-role"
  assume_role_policy = data.aws_iam_policy_document.ec2_assume.json
  # the trust policy's JSON
}

# ---------- Permission 1: Systems Manager (replaces SSH) ----------
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.app.name                                  # the role's NAME (not its ARN)
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore" # the AWS-managed policy for Systems Manager
}

# ---------- Permission 2: read-only access to the site bucket ----------
data "aws_iam_policy_document" "site_read" {
  statement {
    sid       = "ListSiteBucket"         # a label, e.g. ListSiteBucket
    actions   = ["s3:ListBucket"]        # listing the bucket
    resources = [aws_s3_bucket.site.arn] # the bucket's ARN
  }

  statement {
    sid       = "ReadSiteObjects"               # e.g. ReadSiteObjects
    actions   = ["s3:GetObject"]                # reading files
    resources = ["${aws_s3_bucket.site.arn}/*"] # the files INSIDE the bucket: its ARN plus a slash and an asterisk
  }

  statement {
    sid       = "ReadArtifactsBucket"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.artifacts.arn]
  }

  statement {
    sid       = "DownloadArtifactsAndSsmStaging"
    actions   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
    resources = ["${aws_s3_bucket.artifacts.arn}/*"]
  }
}

resource "aws_iam_role_policy" "site_read" {
  name   = "${local.name_prefix}-site-read"            # a short name for this policy
  role   = aws_iam_role.app.id                         # the role's id
  policy = data.aws_iam_policy_document.site_read.json # the policy document's JSON
}

# ---------- The holder that attaches the role to an EC2 instance ----------
resource "aws_iam_instance_profile" "app" {
  name = "${local.name_prefix}-app-profile" # "<name prefix>-app-profile"
  role = aws_iam_role.app.name              # the role's name
}

