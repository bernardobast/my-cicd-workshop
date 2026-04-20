# =========================
# CONFIG
# =========================
$PROJECT_ID = "project-ef801521-090f-4fa8-9b5"
$PROJECT_NUMBER = "518851495309"

$SA_NAME = "cicd-workshop-sa"
$POOL_ID = "github-pool"
$PROVIDER_ID = "github-provider"


# =========================
# GET PROJECT NUMBER
# =========================
$SA_EMAIL = "$SA_NAME@$PROJECT_ID.iam.gserviceaccount.com"

# =========================
# Remove Permissions
# =========================
gcloud iam service-accounts remove-iam-policy-binding $SA_EMAIL `
  --role="roles/iam.workloadIdentityUser" `
  --member="principalSet://iam.googleapis.com/projects/$PROJECT_NUMBER/locations/global/workloadIdentityPools/$POOL_ID/*"

# Write-Host "Project: $PROJECT_ID"
# Write-Host "Project Number: $PROJECT_NUMBER"
# Write-Host "Service Account: $SA_EMAIL"

# # =========================
# # ENABLE APIS
# # =========================
# gcloud services enable `
#   iam.googleapis.com `
#   iamcredentials.googleapis.com `
#   sts.googleapis.com `
#   cloudfunctions.googleapis.com `
#   cloudbuild.googleapis.com `
#   artifactregistry.googleapis.com `
#   run.googleapis.com

# # =========================
# # CREATE SERVICE ACCOUNT
# # =========================
# gcloud iam service-accounts create $SA_NAME `
#   --display-name="CI/CD Workshop SA"

# # =========================
# # ASSIGN ROLES TO SA
# # =========================
# $roles = @(
#   "roles/cloudfunctions.developer"
#   "roles/cloudbuild.builds.editor"
#   "roles/artifactregistry.writer"
#   "roles/run.admin"
# )

# foreach ($role in $roles) {
#   gcloud projects add-iam-policy-binding $PROJECT_ID `
#     --member="serviceAccount:$SA_EMAIL" `
#     --role="$role"
# }

# # =========================
# # CREATE WORKLOAD IDENTITY POOL
# # =========================
# gcloud iam workload-identity-pools create $POOL_ID `
#   --location="global" `
#   --display-name="GitHub Pool"

# # =========================
# # CREATE OIDC PROVIDER (OPEN)
# # =========================
# gcloud iam workload-identity-pools providers create-oidc $PROVIDER_ID `
#   --location="global" `
#   --workload-identity-pool=$POOL_ID `
#   --display-name="GitHub Provider" `
#   --issuer-uri="https://token.actions.githubusercontent.com" `
#   --attribute-mapping="google.subject=assertion.sub,attribute.repository=assertion.repository" `
#   --attribute-condition="assertion.repository != ''"

# # =========================
# # ALLOW ANY GITHUB REPO TO IMPERSONATE SA
# # =========================
# gcloud iam service-accounts add-iam-policy-binding $SA_EMAIL `
#   --role="roles/iam.workloadIdentityUser" `
#   --member="principalSet://iam.googleapis.com/projects/$PROJECT_NUMBER/locations/global/workloadIdentityPools/$POOL_ID/*"

# # =========================
# # OUTPUT VALUES FOR GITHUB
# # =========================
# $PROVIDER = "projects/$PROJECT_NUMBER/locations/global/workloadIdentityPools/$POOL_ID/providers/$PROVIDER_ID"

# Write-Host "`n========== OUTPUT =========="
# Write-Host "Workload Identity Provider:"
# Write-Host $PROVIDER

# Write-Host "`nService Account:"
# Write-Host $SA_EMAIL

# Write-Host "`nUse this in GitHub Actions:"
# Write-Host @"
# - uses: google-github-actions/auth@v2
#   with:
#     workload_identity_provider: "$PROVIDER"
#     service_account: "$SA_EMAIL"
# "@