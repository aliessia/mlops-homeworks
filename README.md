# Terraform VPC + EKS Cluster Deployment

Цей проєкт створює інфраструктуру AWS для сервісів на базі Kubernetes, використовуючи Terraform та офіційні модулі:

- terraform-aws-modules/vpc/aws  
- terraform-aws-modules/eks/aws

## Створювані компоненти

- VPC з public та private сабнетами  
- NAT Gateway та Internet Gateway  
- Kubernetes кластер EKS у регіоні eu-north-1  
- Дві node groups на t3.micro (cpu_nodes та gpu_nodes)  
- Зберігання Terraform state у S3 бакеті mlops-tfstate-alesya  

---

## Передумови

### Встановлення Terraform
```bash
brew install hashicorp/tap/terraform
Встановлення kubectl
brew install kubectl

Налаштування AWS профілю

Створити IAM User

Згенерувати Access Key

Надати права:

AdministratorAccess

AmazonS3FullAccess

Налаштувати AWS CLI:

aws configure --profile default

Створення S3 bucket для Terraform state
aws s3api create-bucket \
  --bucket mlops-tfstate-alesya \
  --region eu-north-1 \
  --create-bucket-configuration LocationConstraint=eu-north-1

Структура проєкту
eks-vpc-cluster/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tf
├── backend.tf
├── vpc/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── backend.tf
├── eks/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── terraform.tf
│   └── backend.tf
└── README.md

Деплой VPC
terraform -chdir=vpc init
terraform -chdir=vpc apply

Деплой EKS
terraform -chdir=eks init
terraform -chdir=eks apply

Підключення до EKS кластера
aws eks \
  --region eu-north-1 \
  update-kubeconfig \
  --name alesya-eks-cluster

Перевірка нод
kubectl get nodes

(base) alesyasoloviova@Alesyas-MBP-2 eks-vpc-cluster % kubectl get nodes

NAME                                        STATUS   ROLES    AGE    VERSION
ip-10-0-2-46.eu-north-1.compute.internal    Ready    <none>   109s   v1.30.14-eks-ecaa3a6
ip-10-0-4-173.eu-north-1.compute.internal   Ready    <none>   108s   v1.30.14-eks-ecaa3a6


