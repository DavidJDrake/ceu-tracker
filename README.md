# CEU Tracker

A comprehensive application for tracking Continuing Education Units (CEUs) for various certifications.

## Architecture

- **Backend**: Python Lambda functions running in Docker containers
- **Infrastructure**: Terraform for Infrastructure as Code
- **Frontend**: Static site hosted in AWS S3
- **Source Control**: GitHub
- **Project Management**: Linear

## Project Structure

```
ceu-tracker/
├── backend/          # Python Lambda functions
├── frontend/         # Static web frontend
├── terraform/        # Infrastructure as Code
└── .github/          # CI/CD workflows
```

## Getting Started

### Prerequisites

- Python 3.11+
- Docker
- Terraform
- AWS CLI configured
- Node.js (for frontend tooling)

### Development Setup

1. Clone the repository
2. Install backend dependencies: `cd backend && pip install -r requirements.txt`
3. Configure AWS credentials
4. Review Terraform configuration in `terraform/`

## Deployment

Deployments are automated through GitHub Actions:
- **Backend**: Triggered on changes to `backend/`
- **Frontend**: Triggered on changes to `frontend/`

## Documentation

- [Backend Documentation](./backend/README.md)
- [Frontend Documentation](./frontend/README.md)
- [Infrastructure Documentation](./terraform/README.md)
- [AWS Setup Guide](./docs/AWS_SETUP.md)
- [IAM Permissions](./docs/IAM_PERMISSIONS.md)

## License

This project is licensed under a **Custom Dual License**:

- **Free for Personal/Non-Commercial Use** - Use freely for personal projects, education, and non-commercial purposes
- **Commercial License Required** - Commercial use requires a separate license agreement

See the [LICENSE](./LICENSE) file for full details.

For commercial licensing inquiries, please contact DavidJDrake@users.noreply.github.com or open an issue on GitHub.

## Contributing

Contributions are welcome! Please note that by contributing to this project, you agree that your contributions will be licensed under the same dual license terms.
