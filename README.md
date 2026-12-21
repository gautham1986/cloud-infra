# Assessment 1: practice build

An empty copy of the Assessment 1 project. Every resource block is here, but every value is blank, so you can type the whole stack in yourself, one step at a time, following the **Assessment 1 step-by-step build guide**.

## How the files work

- **Every file starts switched off.** It is wrapped in a comment, so Terraform ignores it. To switch a file on, delete its line that starts with `/* ====` and its line that ends with `==== */`.
- **`""` is a value to type, `[]` a list, `{}` a map.** The comment at the end of each line says what belongs there.
- **Run Terraform only inside this folder:** `cd ~/assesement-1/practice`.

## Fill order

| Step | Switch on and fill | Expected `plan` |
|---|---|---|
| 1 | `versions.tf` | `terraform init` succeeds |
| 2 | `variables.tf`, `terraform.tfvars` | No changes |
| 3 | `providers.tf`, `data.tf`, `locals.tf`, `outputs.tf` (first two outputs) | Changes to Outputs only |
| 4 | `network.tf` | 11 to add |
| 5 | `routing.tf` | 16 to add |
| 6 | `security.tf` | 8 to add |
| 7 | `s3.tf`, `iam.tf`, output `site_bucket` | 7 to add |
| 8 | `compute.tf`, `scripts/user_data.sh.tftpl`, output `instance_ids` | 3 to add |
| 9 | `tls.tf`, output `certificate_arn` | 3 to add |
| 10 | `alb.tf`, outputs `alb_dns_name`, `alb_url` | 7 to add |
| 11 | `backend.tf` | No changes after `init -migrate-state` |

Total: 55 resources. Run `terraform destroy` at the end of every session.
