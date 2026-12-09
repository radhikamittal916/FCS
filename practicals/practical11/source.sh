#!/usr/bin/env bash
set -e
echo "Google Compute Engine VM setup reference:"
cat <<'EOF'
1. Open https://console.cloud.google.com/ and create/select a project.
2. Open Compute Engine -> VM instances and enable the Compute Engine API.
3. Create an instance named fcs-vm.
4. Choose a region/zone and machine type such as e2-micro (check current pricing/eligibility).
5. Choose Ubuntu 22.04 LTS and an appropriate boot disk.
6. Create the instance, then use SSH in the browser.
EOF
echo
echo "Equivalent gcloud command (run only after installing/configuring gcloud):"
cat <<'EOF'
gcloud compute instances create fcs-vm --zone=asia-south1-a \\
  --machine-type=e2-micro --image-family=ubuntu-2204-lts \\
  --image-project=ubuntu-os-cloud
EOF
echo
echo "Basic VM commands:"
bash "$(dirname "$0")/vm_commands.sh"
