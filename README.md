Aurora Stream Infrastructure Readme
AuroraStream Infrastructure (Terraform)
Overview

AuroraStream is a production‑grade, multi‑environment AWS infrastructure built entirely with Terraform. The project demonstrates how to design, deploy, validate, and safely destroy a modern cloud backend using real AWS services—not mock examples.

This repository is intentionally structured to reflect how infrastructure is built in real organizations, with clear environment separation, reusable modules, and security‑first design.

⚠️ Cost & Safety Note
Development, staging, and production environments are designed to be fully destroyable. Resources may be applied temporarily for validation and then destroyed to prevent ongoing charges.

Architecture Summary

The platform implements a secure, scalable backend for a streaming‑style application.

Core Services

API Gateway (HTTP API) – Public API entry point

AWS Lambda – Stateless backend compute

Amazon Cognito – User authentication & JWT issuance

Application Load Balancer + Auto Scaling – Scalable compute tier

Amazon RDS (PostgreSQL) – Relational database layer

Amazon S3 – Static website, media storage, logs

VPC (Multi‑AZ) – Public and private subnet design

IAM – Least‑privilege roles for services

CloudWatch – Logging and observability

Security Highlights

JWT‑protected API routes using Cognito authorizers

Private subnets for compute and database resources

IAM roles scoped per service (Lambda, EC2, API Gateway)

Public access blocks on all S3 buckets

Repository Structure
aurorastream-infra/
├── envs/
│   ├── dev/
│   ├── stage/
│   └── prod/
├── modules/
│   ├── api/
│   ├── auth/
│   ├── compute/
│   ├── database/
│   ├── domain/
│   ├── edge/
│   ├── network/
│   ├── observability/
│   ├── security/
│   └── storage/
├── .gitignore
└── README.md
Environments

Each environment is fully isolated:

dev – Rapid iteration and testing

stage – Pre‑production validation

prod – Production‑equivalent configuration

Each environment maintains its own:

Terraform state

Variable values

Deployment lifecycle

Environment Promotion Strategy

This project follows a copy‑forward promotion model:

Validate changes in dev

Promote identical infrastructure to stage

Apply final configuration to prod

This ensures:

No configuration drift

Predictable deployments

Safe rollback via Terraform destroy

Validation Performed

The infrastructure was validated end‑to‑end by:

Authenticating users via Cognito

Retrieving valid JWT tokens

Calling protected API Gateway endpoints

Executing Lambda functions successfully

Confirming CloudWatch logs and permissions

This confirms that:

Cognito → API Gateway → Authorizer → Lambda → Response

is correctly implemented.

Terraform Usage
Initialize
terraform init
Plan
terraform plan
Apply
terraform apply
Destroy (Recommended after testing)
terraform destroy
Why This Project Matters

This repository demonstrates:

Real AWS service integration (not toy examples)

Proper Terraform module design

Multi‑environment cloud architecture

Security‑aware infrastructure decisions

Cost‑controlled deployment practices

This mirrors real‑world cloud engineering workflows used in professional teams.

Notes on Cost Control

To avoid unnecessary AWS charges:

Resources are applied only for validation

All environments can be safely destroyed

No production resources are left running by default

Disclaimer

This project is intended for educational and portfolio purposes. Domain names, certificates, and production resources may not remain active after validation.