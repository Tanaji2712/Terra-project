# Modular AWS EKS Terraform example

This project creates:
- A VPC with public and private subnets in two Availability Zones.
- An Internet Gateway and public route table.
- One NAT Gateway and a private route table.
- An EKS control plane.
- An IAM role for the EKS control plane.
- An IAM role and managed node group for EC2 worker nodes.

## Requirements

- Terraform >= 1.5
- AWS CLI configured with credentials
- kubectl
- IAM permissions to create VPC, EC2, EKS, IAM and related resources

## Before applying

1. Confirm the Kubernetes version is supported by EKS in your selected region.
2. Confirm the Availability Zones exist in your account/region.
3. Review the cost of NAT Gateway, EKS control plane, EC2 nodes, EBS and data transfer.
4. For a production environment, restrict the public EKS API endpoint to trusted CIDRs or use private-only access with network connectivity to the VPC.
5. Consider enabling EKS control-plane logging, encryption, managed add-ons, and a dedicated IAM role for the VPC CNI via IRSA or EKS Pod Identity.
6. Configure a remote, encrypted, versioned S3 Terraform backend and state locking before team/production use.

## Deploy

Copy the example variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Then:

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

Connect kubectl:

```bash
aws eks update-kubeconfig --region ap-south-1 --name demo-eks-cluster
kubectl get nodes
kubectl get pods -A
```

## Destroy lab resources

```bash
terraform destroy
```

Destroying resources can delete cluster workloads and networking. Confirm you are in the correct AWS account and workspace first.

## Module boundaries

- `modules/vpc`: networking resources and subnet outputs.
- `modules/eks`: EKS control plane, IAM roles, and managed node group.
- Root module: provider configuration, variables, module composition, and outputs.

The example uses one NAT Gateway to reduce lab cost. This creates a single-AZ NAT dependency; for production, evaluate one NAT Gateway per AZ and route each private subnet through its AZ-local NAT Gateway.
