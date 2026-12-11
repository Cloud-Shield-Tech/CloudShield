# CloudShield — Hybrid Cloud-Native Edu Hub

## 1. Project Overview

CloudShield is a secure hybrid cloud-native educational platform designed to integrate educational applications through containerization, Kubernetes orchestration, automated CI/CD, cloud infrastructure, monitoring, and disaster recovery.

The platform provides a centralized, scalable, secure, and cost-effective educational environment.

## 2. Project Objectives

- Integrate four educational applications.
- Implement Docker-based containerization.
- Establish a secure GitHub development workflow.
- Implement automated CI/CD using GitHub Actions.
- Deploy applications using K3s Kubernetes.
- Extend infrastructure to AWS EC2.
- Implement monitoring, autoscaling, and failover testing.
- Establish automated backup and disaster recovery.
- Maintain secure and cost-effective cloud infrastructure.

## 3. System Architecture

```mermaid
flowchart TD
    A[Development Team] --> B[GitHub Feature Branches]
    B --> C[Pull Requests]
    C --> D[Team Leader Review]
    D --> E[Develop Branch]
    E --> F[GitHub Actions CI/CD]
    F --> G[Automated Testing]
    G --> H[Docker Image Build]
    H --> I[Security Scanning]
    I --> J[Amazon ECR]
    J --> K[Local K3s Staging]
    K --> L[Approved AWS EC2 K3s Deployment]
    L --> M[WordPress]
    L --> N[Moodle LMS]
    L --> O[Student Information System]
    L --> P[Automated Reporting]
    L --> Q[Prometheus and Grafana]
    L --> R[Backup and Recovery]
    R --> S[Amazon S3]
    L --> T[Acceptance Testing]
    T --> U[Main Branch Release]
```

The diagram represents the target architecture. Advanced CI/CD, cloud deployment, and monitoring remain under implementation.

## 4. Integrated Applications

| Application | Technology | Local Port |
|---|---|---|
| Student Information System | PHP and MySQL | 8081 |
| Learning Management System | Moodle and MySQL | 8082 |
| Educational Website | WordPress and MySQL | 8080 |
| Automated Reporting | Python and MySQL | On-demand job |

## 5. Technology Stack

| Category | Technology |
|---|---|
| Operating System | Ubuntu Linux |
| Version Control | Git |
| Repository Management | GitHub Organization |
| Containerization | Docker |
| Multi-container Management | Docker Compose |
| Container Orchestration | K3s Kubernetes |
| CI/CD | GitHub Actions |
| Container Registry | Amazon ECR |
| Cloud Infrastructure | AWS EC2 |
| Cloud Networking | AWS VPC |
| Cloud Security | AWS IAM and Security Groups |
| Persistent Storage | Docker Volumes, Kubernetes PVCs, AWS EBS |
| Backup Storage | Local Storage and AWS S3 |
| Monitoring | Prometheus |
| Visualization | Grafana |
| Database | MySQL |
| Reporting | Python and CSV |

## 6. Team Responsibilities

| Member | Role | Responsibilities | Planned Workload |
|---|---|---|---|
| M1 | Team Leader and DevOps Architect | GitHub, CI/CD, integration, code review, testing and final release | 25% |
| M2 | Application Engineer | Moodle and WordPress | 18% |
| M3 | Kubernetes Engineer | K3s, deployments, monitoring, scaling and failover | 19% |
| M4 | AWS Cloud Engineer | AWS EC2, ECR, networking, security and financial proposal | 20% |
| M5 | SIS and Reporting Engineer | SIS, reporting, backup and disaster recovery | 18% |

Workload percentages represent planned responsibility distribution, not implementation progress.

## 7. GitHub Branch Strategy

| Branch | Owner | Purpose |
|---|---|---|
| main | M1 | Final approved release |
| develop | M1 | Central integration and testing |
| feature/integration | M1 | Shared system integration |
| feature/cicd | M1 | CI/CD implementation |
| feature/moodle | M2 | Moodle development |
| feature/wordpress | M2 | WordPress development |
| feature/kubernetes | M3 | Kubernetes infrastructure |
| feature/aws | M4 | AWS cloud infrastructure |
| feature/student-system | M5 | SIS development |
| feature/reporting | M5 | Reporting and backup implementation |

The original feature/integration branch contains legacy commits and must not be merged directly until the Team Leader completes its reconciliation.

Temporary preparation and documentation branches may be used when required.

## 8. GitHub Issues and Task Distribution

| Issue | Task | Responsible |
|---|---|---|
| #4 | CI/CD and Shared System Integration | M1 |
| #5 | Moodle Configuration | M2 |
| #6 | WordPress Configuration | M2 |
| #7 | K3s Cluster Implementation | M3 |
| #8 | Monitoring, Autoscaling and Failover | M3 |
| #9 | AWS EC2, K3s and ECR Infrastructure | M4 |
| #10 | AWS Financial Proposal | M4 |
| #11 | SIS Database and Application Testing | M5 |
| #12 | Automated Reporting Corrections | M5 |
| #13 | Separate Unrelated Moodle Changes | M5 |
| #14 | Backup and Disaster Recovery | M5 |

All members must review their assigned issues, follow the implementation checklists, and provide testing evidence.

Issues: https://github.com/Cloud-Shield-Tech/CloudShield/issues

## 9. Development Workflow

```mermaid
flowchart TD
    A[Assigned GitHub Issue] --> B[Assigned Feature Branch]
    B --> C[Code Development]
    C --> D[Local Testing]
    D --> E[Git Commit]
    E --> F[Git Push]
    F --> G[Pull Request to Develop]
    G --> H[Team Leader Review]
    H --> I{Accepted?}
    I -->|No| C
    I -->|Yes| J[Leader Merge into Develop]
    J --> K[Integration Testing]
    K --> L[Approved Release into Main]
```

### Development Rules

- Members must work on their assigned feature branches.
- Members must test their implementation before pushing.
- All feature pull requests must target develop.
- Direct pushes to main and develop are prohibited by team policy.
- Members must not merge pull requests without Team Leader authorization.
- The Team Leader manages final integration and release.
- Shared configuration changes require Team Leader coordination.
- GitHub issues remain open until implementation and testing are accepted.

Technical enforcement of leader-only merging must be verified separately.

## 10. Repository Setup

### Prerequisites

- Ubuntu Linux
- Git
- Docker Engine
- Docker Compose v2
- GitHub repository access
- Internet connectivity

### Clone Repository

```bash
git clone https://github.com/Cloud-Shield-Tech/CloudShield.git
cd CloudShield
git fetch origin
```

### Existing Repository Users

```bash
git remote set-url origin https://github.com/Cloud-Shield-Tech/CloudShield.git
git fetch origin
```

### Switch to Assigned Branch

Example for the Kubernetes Engineer:

```bash
git switch feature/kubernetes
```

Always check that the working tree is clean before switching branches.

## 11. Local Environment Configuration

For a new environment only:

```bash
cp .env.example .env
chmod 600 .env
nano .env
```

Replace every placeholder with a different random alphanumeric password of at least 24 characters.

Never overwrite an existing configured .env file.

Never commit actual credentials.

Validate the configuration:

```bash
docker compose config --quiet
```

If Docker requires elevated permissions in your environment, use sudo.

## 12. Local Docker Deployment

Start application and database pairs individually:

```bash
docker compose up -d --build student-system
docker compose up -d --build wordpress
docker compose up -d --build moodle
```

Check container status:

```bash
docker compose ps
```

### Application Access

- WordPress: http://localhost:8080
- Student Information System: http://localhost:8081
- Moodle: http://localhost:8082

The integrated local application ports are bound to localhost.

### SIS Configuration

Use the administrator password configured as SIS_ADMIN_PASSWORD in the local .env file.

### Moodle Configuration

| Parameter | Value |
|---|---|
| Database Type | MySQL |
| Database Host | moodle-db |
| Database Name | moodle_db |
| Database User | moodle_user |
| Database Password | From .env |
| Moodle Data Path | /var/moodledata |

The original Moodle build uses the 4.5 stable branch and requires internet connectivity. Pin exact versions for reproducible releases.

WordPress and Moodle initial setup may require manual configuration.

### Automated Reporting

```bash
docker compose --profile jobs run --rm --build reporting
```

Verify successful CSV generation and persistent report storage.

## 13. Kubernetes Infrastructure

The target Kubernetes architecture consists of:

- One K3s server node.
- At least three K3s worker nodes.
- Application Deployments.
- MySQL StatefulSets.
- Kubernetes Services.
- ConfigMaps and Secrets.
- Persistent Volume Claims.
- Reporting CronJob.
- Horizontal Pod Autoscaler.
- Network Policies.

Basic verification commands:

```bash
kubectl get nodes
kubectl get pods -n cloudshield
kubectl get svc -n cloudshield
kubectl get pvc -n cloudshield
```

A single K3s server does not provide control-plane high availability.

Worker-node failover and persistent data recovery must be tested.

## 14. AWS Cloud Infrastructure

The current cloud deployment strategy uses K3s on AWS EC2.

Target AWS services:

- Amazon EC2
- Amazon ECR
- Amazon VPC
- AWS IAM
- AWS Security Groups
- Amazon EBS
- Amazon S3
- AWS Budgets

AWS EKS may be evaluated as a future alternative.

AWS account activation, cloud resource provisioning, ECR authentication, and deployment testing remain subject to implementation and budget approval.

No billable resources may be provisioned without Team Leader approval.

## 15. CI/CD Pipeline

The target CI/CD workflow includes:

1. Repository checkout.
2. Configuration validation.
3. Automated application testing.
4. Docker image building.
5. Container security scanning.
6. Amazon ECR image publishing.
7. Local K3s staging deployment.
8. Integration and acceptance testing.
9. Approved AWS K3s deployment.
10. Final release management.

A basic CI pipeline has previously passed Docker image build testing.

Post-transfer verification and advanced CI/CD implementation are pending.

## 16. Monitoring and Autoscaling

The monitoring strategy includes:

- Kubernetes Metrics Server.
- Prometheus metrics collection.
- Grafana visualization.
- CPU and memory monitoring.
- Node and pod health monitoring.
- Horizontal Pod Autoscaler.
- Controlled worker-node failure testing.
- Application recovery verification.

Monitoring and failover capabilities must be validated before being declared operational.

## 17. Backup and Disaster Recovery

### Local Backup

With required application services running:

```bash
sudo bash scripts/backup.sh
```

Verify backup checksums and copy backups to approved secure off-machine storage.

### SIS Restoration

Restore into an isolated recovery schema using:

```bash
sudo bash scripts/restore-sis.sh backups/<timestamp>/sis_db.sql
```

Replace the timestamp placeholder with the actual backup directory.

Do not restore over the active production database.

### Recovery Targets

| Metric | Target |
|---|---|
| Recovery Point Objective (RPO) | 24 hours |
| Recovery Time Objective (RTO) | 4 hours |
| Target Availability | 99% |

These are design targets, not measured guarantees.

Full WordPress, Moodle, reporting, and off-site recovery testing remains under implementation.

## 18. Security Policy

- Never commit .env files.
- Never upload actual passwords, access tokens, or private keys.
- Never commit Kubernetes secret files containing credentials.
- Never upload backup files containing sensitive data.
- Use synthetic student data for testing.
- Apply least-privilege access.
- Use secure AWS authentication.
- Coordinate shared configuration changes with M1.
- Never force-push protected branches.
- Do not delete existing database volumes.
- Never use docker compose down -v on an environment containing required data.

## 19. Repository Structure

```text
CloudShield/
├── .github/
├── apps/
│   ├── moodle/
│   ├── reporting/
│   ├── student-system/
│   └── wordpress/
├── aws/
├── docs/
├── kubernetes/
├── monitoring/
├── scripts/
├── .env.example
├── .gitignore
├── docker-compose.yml
└── README.md
```

## 20. Current Project Status

| Component | Status |
|---|---|
| GitHub Organization | Completed |
| Repository Transfer | Completed |
| Feature Branch Creation | Completed |
| Member Repository Access | Configured |
| Local Docker Environment | Basic Testing Completed |
| Four Application Functionality | Basic Testing Completed |
| Shared Security Configuration | Merged into Develop |
| Legacy Pull Request Cleanup | Completed |
| GitHub Issues Creation | 11 Issues Created |
| Team Task Assignment | Completed |
| SIS Fresh Installation Testing | Pending |
| Basic CI Post-transfer Verification | Pending |
| Advanced CI/CD | Pending |
| Kubernetes Deployment | Pending |
| AWS Deployment | Pending |
| Monitoring and Autoscaling | Pending |
| Full Disaster Recovery Testing | Pending |
| Final System Acceptance | Pending |

## 21. Project Management

Organization: Cloud-Shield-Tech

Repository: CloudShield

Project: Hybrid Cloud-Native Edu Hub

Team Leader: SALARZAI360

Development Branch: develop

Release Branch: main

Repository URL:
https://github.com/Cloud-Shield-Tech/CloudShield

---

CloudShield is an academic cloud-native implementation project. It is not yet production-ready. All members must follow the assigned responsibilities, security requirements, and leader-controlled development workflow.
