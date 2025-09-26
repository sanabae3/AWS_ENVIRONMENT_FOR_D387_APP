
## AWS Environment and Resources Deployed

### 1. **Provider Configuration** (`provider.tf`, `versions.tf`)
- Defines **AWS** as the cloud provider.
- Specifies the AWS region where resources are provisioned.
- Locks Terraform and provider versions to maintain compatibility.

### 2. **VPC Networking** (`main.tf`)
- Creates a **VPC (Virtual Private Cloud)** to isolate resources.
- Public and private **subnets** are provisioned across availability zones.
- Internet Gateway and NAT Gateway enable controlled inbound and outbound traffic.
- Route tables ensure proper routing between subnets and the internet.

### 3. **Security Groups**
- Define inbound/outbound firewall rules.
- Allow HTTP/HTTPS traffic to the application.
- Restrict administrative access (e.g., SSH) where required.

### 4. **ECS (Elastic Container Service)**
- ECS cluster defined to orchestrate containers.
- Uses **Fargate** launch type for serverless container hosting.
- ECS task definition pulls the Docker image for the application.

### 5. **Application Load Balancer (ALB)**
- Distributes requests across ECS tasks.
- Performs health checks to ensure only healthy containers receive traffic.
- Exposes a single DNS endpoint for users to access the application.

### 6. **Outputs** (`outputs.tf`)
- Provides key values after deployment, such as:
  - ALB DNS name → used to access the application.
  - ECS cluster/service names.

### 7. **Variables and Auto Variables** (`variables.tf`, `d387.auto.tfvars`)
- Parameters like region, VPC CIDR ranges, instance sizes, and desired counts are externalized.
- The `.auto.tfvars` file supplies default values so `terraform apply` runs without manual prompts.

---

## Deployment Flow

### 1. **Initialize Terraform**
   ```
   terraform init 
   ```

### 2**Review the Execution Plan**

   ```terraform plan ```


### 3**Apply Configuration to Deploy Resources**

 ``` terraform apply -auto-approve ```


### 4 **Retrieve Outputs**
Terraform prints the ALB DNS name in the output. This DNS is used to access the deployed application.

### **Destroy Environment** 

 ``` terraform destroy -auto-approve ```

