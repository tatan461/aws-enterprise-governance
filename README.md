# AWS Enterprise Security & Governance Infrastructure

A modular Terraform configuration that deploys a baseline security, data encryption, and centralized logging architecture on AWS following the Security Pillar of the AWS Well-Architected Framework.

The primary objective of this deployment is to isolate data-at-rest encryption from default AWS-managed keys using a dedicated cryptographic boundary, while setting up centralized log storage and automated infrastructure event filtering.

Infrastructure fully provisioned as code (IaC) with Terraform.

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)

---

## Infrastructure Security Layers

The system organizes governance and observability components into three isolated logical blocks:

```mermaid
flowchart TD
    Services[AWS Cloud Services] --> KMS[AWS KMS - Customer Managed Keys]
    Services --> CloudWatch[CloudWatch Centralized Logs]
    CloudWatch --> SNS[Amazon SNS - Proactive Alerting]
```

* **Cryptographic Boundary (AWS KMS):** Provisions a Customer Managed Key (CMK) configured with automated annual key rotation. This enforces precise key administrative policies and separates internal telemetry data protection from standard platform defaults.
* **Centralized Log Storage (Amazon S3):** Establishes an enterprise repository bucket intended for multi-service security ingestion. Access stability is enforced by enabling default server-side encryption backed by the custom KMS key.
* **Observability & Metric Alarms (Amazon CloudWatch & SNS):** Configures a structured CloudWatch Log Group alongside a metric filter designed to parse system events for specific authorization failures (`AccessDenied` / `*UnauthorizedOperation`). Real-time anomaly thresholds route alert notifications directly into an **Amazon SNS** distribution topic.

---

## Repository Structure

The code layout separates core operational orchestration variables from standalone security module blocks:

```text
├── terraform/                # Infrastructure as Code orchestration folder
│   ├── modules/
│   │   ├── kms/              # Cryptographic Customer Managed Keys
│   │   ├── audit/            # Encrypted centralized storage configuration
│   │   └── monitoring/       # Log filtering, metric alarms, and SNS channels
│   ├── main.tf               # Root file mapping cryptographic and telemetry data flows
│   ├── providers.tf          # AWS provider limits and backend constraints
│   ├── variables.tf          # Environmental baseline input parameters
│   └── outputs.tf            # Active security resource metrics and cryptographic ARNs
└── README.md                 # System engineering documentation
```

---

## How to Deploy

### Prerequisites
* Valid AWS CLI credentials configured within your active workspace terminal.
* Terraform CLI executable binary installed locally (`>= 1.5.0`).

### Deployment Steps
1. **Change directory into the IaC configuration folder:**
   ```powershell
   cd terraform
   ```

2. **Initialize the working environment and download provider dependencies:**
   ```powershell
   .\terraform.exe init
   ```

3. **Execute standard syntax checks to verify layout validity:**
   ```powershell
   .\terraform.exe validate
   ```

4. **Preview the planned structural modifications to the account infrastructure:**
   ```powershell
   .\terraform.exe plan
   ```

5. **Deploy the security and logging components to AWS:**
   ```powershell
   .\terraform.exe apply -auto-approve
   ```

---

## Clean Up

To tear down all active telemetry setups and prevent recurring maintenance fees associated with customer-managed cryptographic keys, run the destruction routine:

```powershell
.\terraform.exe destroy -auto-approve
```

---

## Architectural Design Decisions

* **Risk Mitigation via Decoupling:** Data encryption is completely isolated from standard AWS service keys. If an AWS-managed default key boundary is altered, company storage metrics remain fully protected under individual KMS key administrative control.
* **FinOps Resource Overhead Management:** Monitoring mechanisms rely entirely on serverless telemetry blocks. Metric filters, log streams, and SNS alert systems generate charges strictly matching live platform transaction activity, keeping idle baseline environment maintenance costs at $0 USD.
