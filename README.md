# aj-demo
## Ground 0 Initilization
gcloud iam service-accounts create storage-manager ^
    --display-name="Cloud Storage Manager" ^
    --description="Service account for managing Cloud Storage buckets"

gcloud projects add-iam-policy-binding PROJECT_ID ^
    --member="serviceAccount:storage-manager@PROJECT_ID.iam.gserviceaccount.com" ^
    --role="roles/storage.admin"

gcloud iam workload-identity-pools create terraform-cloud-pool ^
    --project=PROJECT_ID ^
    --location="global" ^
    --display-name="Terraform Cloud Pool" ^
    --description="Workload Identity Federation for Terraform Cloud"

gcloud iam workload-identity-pools create terraform-cloud-pool ^
    --project=PROJECT_ID ^
    --location="global" ^
    --display-name="Terraform Cloud Pool" ^
    --description="Workload Identity Federation for Terraform Cloud"

gcloud iam workload-identity-pools providers create-oidc terraform-cloud-provider ^
    --project=PROJECT_ID ^
    --location="global" ^
    --workload-identity-pool="terraform-cloud-pool" ^
    --display-name="Terraform Cloud OIDC Provider" ^
    --issuer-uri="https://app.terraform.io" ^
    --allowed-audiences="gcp.workload.identity" ^
    --attribute-mapping="google.subject=assertion.sub,attribute.aud=assertion.aud,attribute.terraform_organization_name=assertion.terraform_organization_name,attribute.terraform_workspace_name=assertion.terraform_workspace_name" ^
    --attribute-condition="assertion.terraform_workspace_name == 'aj-demo' && assertion.terraform_organization_name == 'Buxbaum'"