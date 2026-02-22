# Terraform AWS Infrastructure (Portfolio Project)

This repository demonstrates a Terraform-based AWS infrastructure setup with:

- Modular design (EC2 instances and Load Balancer)
- Multi-environment support (dev / prod)
- Remote state stored in S3 with DynamoDB locking
- Variable-driven configuration

## Structure

- `modules/` – reusable Terraform modules
- `environments/` – environment-specific roots
- `bootstrap/` – one-time backend infrastructure
