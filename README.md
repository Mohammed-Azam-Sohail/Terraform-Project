# Terraform – AWS Infrastructure Provisioning

This project demonstrates end-to-end infrastructure provisioning using Terraform on AWS. It creates a multi-AZ VPC with public and private subnets, Internet Gateway, route tables and security groups, then deploys an EC2 instance within a public subnet. EC2 user data automates Nginx installation and configuration, while Terraform manages the infrastructure lifecycle and exposes deployment details through outputs.

## 1. Architecture

```text
                    TERRAFORM (IaC)
                           |
                  AWS PROVIDER CONFIG
                    Region: us-west-2
                           |
                    TERRAFORM APPLY
                           |
                           v
                 +-----------------------+
                 |     AWS VPC           |
                 |    10.0.0.0/16        |
                 |                       |
                 |  INTERNET GATEWAY     |
                 |  (Attached to VPC)    |
                 |          |            |
                 |  PUBLIC ROUTE TABLE   |
                 |  0.0.0.0/0 -> IGW     |
                 |          |            |
                 |  +-----------------+  |
                 |  | AZ: us-west-2a  |  |
                 |  |                 |  |
                 |  | Public Subnet   |  |
                 |  | 10.0.1.0/24     |  |
                 |  |       |         |  |
                 |  | EC2 t3.micro    |  |
                 |  | Amazon Linux 23 |  |
                 |  |       |         |  |
                 |  |     NGINX       |  |
                 |  |                 |  |
                 |  | Private Subnet  |  |
                 |  | 10.0.11.0/24    |  |
                 |  +-----------------+  |
                 |                       |
                 |  +-----------------+  |
                 |  | AZ: us-west-2b  |  |
                 |  |                 |  |
                 |  | Public Subnet   |  |
                 |  | 10.0.2.0/24     |  |
                 |  |                 |  |
                 |  | Private Subnet  |  |
                 |  | 10.0.12.0/24    |  |
                 |  +-----------------+  |
                 |                       |
                 |  PRIVATE ROUTE TABLE  |
                 |  Local VPC route only |
                 |  No NAT Gateway       |
                 +-----------------------+
```

## 2. Infrastructure Provisioned

| Component | Configuration |
|---|---|
| Cloud provider | AWS |
| Region | us-west-2 (Oregon) |
| VPC CIDR | `10.0.0.0/16` |
| Availability Zones | 2 |
| Public subnets | `10.0.1.0/24`, `10.0.2.0/24` |
| Private subnets | `10.0.11.0/24`, `10.0.12.0/24` |
| Internet Gateway | 1 |
| Route tables | Public and private |
| EC2 instance | `t3.micro` |
| Operating system | Amazon Linux 2023 |
| Web server | Nginx |
| Root volume | 8 GB encrypted gp3 |

## 3. Project Structure

```text
Terraform-Project/
│
├── provider.tf
├── versions.tf
├── variables.tf
├── main.tf
├── az.tf
│
├── igw.tf
├── public_subnets.tf
├── private_subnets.tf
├── public_routes.tf
├── private_routes.tf
│
├── sg.tf
├── ec2.tf
├── nginx.sh
│
├── outputs.tf
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## 5. Security Configuration

**Security Group Rules**

- Inbound: TCP port 80 (HTTP) from `0.0.0.0/0`.
- Outbound: TCP port 443 (HTTPS) to `0.0.0.0/0`.


## 6. Deployment

Initialize the working directory:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the execution plan:

```bash
terraform plan
```

Provision the infrastructure:

```bash
terraform apply
```

## 7. Outputs

Retrieve the deployed EC2 details:

```bash
terraform output
```

Retrieve the website URL:

```bash
terraform output website_url
```

The Nginx web page displays a deployment message confirming that the instance was provisioned and configured through Terraform.

## 8. Cleanup

Destroy the provisioned infrastructure when testing is complete:

```bash
terraform destroy
```
