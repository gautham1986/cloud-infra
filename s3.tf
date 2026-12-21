# =============================================================================
# STEP 7 · s3.tf · the bucket that holds the website
#
# This file is switched OFF. To switch it ON, delete the line that starts
# with "/* ====" below and the line that ends with "==== */" at the bottom.
# Switch on iam.tf in the same step.
# =============================================================================
/* ==== DELETE THIS LINE TO SWITCH THE FILE ON ====

# ---------- Bucket for the static site ----------
resource "aws_s3_bucket" "site" {
  bucket        = ""   # globally unique: "<name prefix>-site-<account ID>"
  force_destroy = ""   # true lets destroy delete it while it still holds files

  tags = {
    Name = ""   # "<name prefix>-site"
  }
}

resource "aws_s3_bucket_public_access_block" "site" {
  bucket                  = ""   # the bucket's id
  block_public_acls       = ""   # true or false
  block_public_policy     = ""   # true or false
  ignore_public_acls      = ""   # true or false
  restrict_public_buckets = ""   # true or false
}

# ---------- Upload every file in ./site ----------
resource "aws_s3_object" "site" {
  for_each = []   # every file under the site folder: the fileset() function

  bucket = ""   # the bucket's id
  key    = ""   # the file's name in the bucket: each.value
  source = ""   # the file on disk: "<this folder>/site/<file name>"
  etag   = ""   # the file's MD5 hash, so changes get uploaded: filemd5()
}

==== AND DELETE THIS LINE ==== */
