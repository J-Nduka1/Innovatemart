 # Innovatemart
 # Project Documentation – EKS Retail Store App Deployment

**Student:** Nduka Joy  
**School ID:** ALT/SOE/024/5412  


## 1. Project Overview
The objective of this assignment was to deploy a sample **Retail Store Application** on AWS using Terraform and Amazon Elastic Kubernetes Service (EKS).  
The infrastructure and application manifests were version-controlled in GitHub, with a simple CI/CD pipeline for validation.



## 2. Architecture Overview


AWS Resources Provisioned**
- **VPC:** With public and private subnets for nodes and services.  
- **EKS Cluster:** Managed Kubernetes cluster hosting the application.  
- **Node Groups:** Worker nodes (`t3.medium`) running microservices.  

**IAM Roles & Policies:**
- Cluster admin role. 
- Read-only developer role (`BedrockDeveloperReadOnly`).  
- **In-cluster Services:** Default dependencies (MySQL, PostgreSQL, DynamoDB Local, Redis, RabbitMQ)

**Kubernetes Setup**
- **aws-auth ConfigMap:** Maps IAM roles/users to Kubernetes RBAC.  
- **Roles & RoleBindings:** Read-only permissions for developers.  
- **Pods & Services:** Microservices deployed as per `retail-store-sample-app` manifests.  



- **Networking**
- UI service exposed through an AWS Elastic Load Balancer (HTTP).
- Internal microservices (catalog, carts, checkout, etc.) communicate inside private subnets.
- **Cluster**
- Kubernetes version: **1.29**
- Managed Node Group using `t3.medium` instances (can be optimised to `t3.small` for cost).



## 3. Application Access
Frontend endpoint (via Load Balancer):  http://ae73ea17c184446daafcdee0d6cfc247-101404329.us-east-1.elb.amazonaws.com/

  Browser shows “Not Secure”  SSL/TLS was not configured.



## 4. IAM & Developer Access
A dedicated read-only IAM user was created for viewing cluster resources.

- Permissions granted:  

- `eks:DescribeCluster`  
- `eks:ListClusters`   
- `eks:AccessKubernetesApi` (via IAM identity mapping)
- **Kubernetes RBAC**: Bound to the built-in `view` ClusterRole.

Deployment Instructions;
 -Cloned repository - 
-Deployed infrastructure with Terraformcd terraform
-Configured kubectl AccessDeployed application manifestsVerified deployment
