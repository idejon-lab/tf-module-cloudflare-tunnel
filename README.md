# tf-module-cloudflare-tunnel

A remotely managed Cloudflare tunnel with a deny-all ingress baseline. Public routing is intentionally held until gateway authentication and TLS are verified. Tokens are obtained out of band and must not enter Terraform state.

Status: published source draft. No authenticated example plan for this source update has been run. Do not tag until the release checklist in the workspace guide is satisfied.

Inputs and outputs: [generated reference](README-module.md).

Run `terraform -chdir=example init`, then `terraform -chdir=example plan -var-file=config/edge-dev.tfvars` using credentials for a disposable test subscription/account. The example provisions its own dependencies. Read the plan before applying; clean up only that example's state afterward.

This module does not configure providers or a backend. Use caller-chosen map keys, not unknown resource IDs, for collections. No credentials are accepted or output.

GitHub Actions: `.github/workflows/checks.yml` runs credential-free PR validation. The Azure Pipelines file is retained as a legacy starter; live example plans are still required before tagging.
