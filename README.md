# qxv-infra
Infrastructure for **QXV — Quantum X Vault**: Terraform (Hetzner Cloud) + Helm (Kubernetes).

## Terraform
15 nodes (cpx41), firewall (22, 30333, 9944, 8080-8087, 9090), locations fsn1/nbg1/hel1.

## Mirror for Russia
HashiCorp registry blocked from RU. Use `terraform.rc` with mirror `https://terraform-mirror.yandexcloud.net/`.

## Quick start
~~~bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform validate && terraform apply
~~~

## Helm

Chart `qxv-node` (StatefulSet, 15 replicas, PVC 500Gi, Service). Install: `helm install qxv helm/qxv-node -f values.yaml`.
