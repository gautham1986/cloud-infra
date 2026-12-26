# =============================================================================
# STEP 7 · s3.tf · the bucket that holds the website


# ---------- Bucket for the static site ----------
resource "aws_s3_bucket" "site" {
  bucket        = "${local.name_prefix}-site-${data.aws_caller_identity.current.account_id}" # globally unique: "<name prefix>-site-<account ID>"
  force_destroy = true                                                                       # true lets destroy delete it while it still holds files

  tags = {
    Name = "${local.name_prefix}-site" # "<name prefix>-site"
  }
}

resource "aws_s3_bucket_public_access_block" "site" {
  bucket                  = aws_s3_bucket.site.id # the bucket's id
  block_public_acls       = true                  # true or false
  block_public_policy     = true                  # true or false
  ignore_public_acls      = true                  # true or false
  restrict_public_buckets = true                  # true or false
}

# ---------- Upload every file in ./site ----------
resource "aws_s3_object" "site" {
  for_each = fileset("${path.module}/site", "**") # every file under the site folder: the fileset() function

  bucket = aws_s3_bucket.site.id                        # the bucket's id
  key    = each.value                                   # the file's name in the bucket: each.value
  source = "${path.module}/site/${each.value}"          # the file on disk: "<this folder>/site/<file name>"
  etag   = filemd5("${path.module}/site/${each.value}") # the file's MD5 hash, so changes get uploaded: filemd5()
}

resource "aws_s3_bucket" "artifacts" {
  bucket        = "${local.name_prefix}-artifacts-${data.aws_caller_identity.current.account_id}"
  force_destroy = true

  tags = {
    Name = "${local.name_prefix}-artifacts"
  }
}

resource "aws_s3_bucket_versioning" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "artifacts" {
  bucket                  = aws_s3_bucket.artifacts.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}