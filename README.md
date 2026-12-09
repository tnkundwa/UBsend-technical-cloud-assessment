# <Project Name>

## 1. Overview
A cloud-native infrastructure and container deployment solution designed to run a scalable, highly available backend service on AWS using Terraform, Docker, Kubernetes, and GitHub Actions.

**Objectives:**
- Provision isolated, multi-AZ cloud networking, compute, and database infrastructure via Infrastructure as Code.
- Package and orchestrate the application securely using hardened Docker containers and Kubernetes manifests.
- Automate configuration validation and container builds through a CI/CD workflow.

## 2. Architecture

![Architecture](AWS-architecture.drawio.png)

## 3. Technology Stack
| Technology | Purpose |
| :--- | :--- |
| **Terraform** | Provisions AWS VPC, subnets, security groups, EKS, and RDS infrastructure |
| **Docker** | Packages the application into a lightweight, multi-stage container image |
| **Kubernetes** | Orchestrates pod deployment, scaling (HPA), health probes, and routing |
| **GitHub Actions** | Automates Terraform/YAML validation |
| **AWS (VPC, EKS, RDS, S3)** | Cloud networking, managed container orchestration, database, and storage |
| **draw.io** | System and network architecture diagramming |

## 4. Project Structure

![Structure](<Screenshot 2026-12-09 142627.png>)

## 5. Prerequisites
Git (>= 2.x)

Docker (>= 24.x)

Terraform (>= 1.5.x)

kubectl (>= 1.28.x)

## 6. Setup and Execution
Clone the repository
Bash
git clone https://github.com/tnkundwa/UBsend-technical-cloud-assessment.git
cd UBsend-technical-cloud-assessment

## 7. Security and Reliability
Network isolation: Only the ALB resides in public subnets; app pods and databases run in private subnets with restricted Security Groups.

Least-privilege permissions: IAM roles scoped strictly to required resources; pods authenticate via IRSA.

## 8 Assumptions and Limitations
### Assumptions:

Deployed on AWS within a single region across two Availability Zones.

Application is stateless and stores persistent data externally in RDS and S3.

Moderate baseline traffic with periodic spikes handled by HPA.

### Limitations:

No live AWS account was available during the assessment, so terraform apply and live cluster deployment were not executed.

Placeholder values are used for domain names, TLS certificate ARNs, and remote state bucket names.

### Decisions:
Separate directories backed by reusable Terraform modules, as it is the safest and easiest structure to maintain as your infrastructure grows I would then create dedicated workspaces.

### Improvements

I didn’t not use any terraform module sources to have the granularity and configure the exact resources I need and nothing more.
What to improve.
Include more variables, tags map more route tables to subnets.
Add more comments in the code to tell what each part is doing and structure my code better by similar combining resources into modules.
As the project grows create also add mor files into the .gitignore file.