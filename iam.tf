# =============================================================================
# STEP 7 · iam.tf · the servers' identity: what they are allowed to do
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ---------- Trust policy: who may use the role ----------
data "aws_iam_policy_document" "ec2_assume" {
  statement {
    actions = []   # the action of taking on a role

    principals {
      type        = ""   # an AWS service
      identifiers = []   # the EC2 service's name
    }
  }
}

resource "aws_iam_role" "app" {
  name               = ""   # "<name prefix>-app-role"
  assume_role_policy = ""   # the trust policy's JSON
}

# ---------- Permission 1: Systems Manager (replaces SSH) ----------
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = ""   # the role's NAME (not its ARN)
  policy_arn = ""   # the AWS-managed policy for Systems Manager
}

# ---------- Permission 2: read-only access to the site bucket ----------
data "aws_iam_policy_document" "site_read" {
  statement {
    sid       = ""   # a label, e.g. ListSiteBucket
    actions   = []   # listing the bucket
    resources = []   # the bucket's ARN
  }

  statement {
    sid       = ""   # e.g. ReadSiteObjects
    actions   = []   # reading files
    resources = []   # the files INSIDE the bucket: its ARN plus a slash and an asterisk
  }
}

resource "aws_iam_role_policy" "site_read" {
  name   = ""   # a short name for this policy
  role   = ""   # the role's id
  policy = ""   # the policy document's JSON
}

# ---------- The holder that attaches the role to an EC2 instance ----------
resource "aws_iam_instance_profile" "app" {
  name = ""   # "<name prefix>-app-profile"
  role = ""   # the role's name
}

==== AND DELETE THIS LINE ==== */
