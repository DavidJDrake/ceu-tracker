# Backend - CEU Tracker

Python-based Lambda functions for the CEU Tracker application.

## Structure

```
backend/
├── functions/          # Lambda function handlers
│   ├── auth/          # Authentication functions
│   ├── certifications/ # Certification management
│   ├── ceus/          # CEU tracking and management
│   └── users/         # User management
├── shared/            # Shared code across functions
│   ├── models/        # Data models
│   ├── utils/         # Utility functions
│   └── validators/    # Input validation
├── tests/             # Unit and integration tests
├── Dockerfile         # Docker container configuration
└── requirements.txt   # Python dependencies
```

## Development

### Local Setup

```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Install development dependencies
pip install -r requirements-dev.txt
```

### Running Tests

```bash
pytest tests/
```

### Building Docker Image

```bash
docker build -t ceu-tracker-backend .
```

## Lambda Functions

Each function directory contains:
- `handler.py` - Main Lambda handler
- `requirements.txt` - Function-specific dependencies (if any)
- `README.md` - Function documentation

## Shared Modules

The `shared/` directory contains code reused across multiple functions:
- **models/**: Pydantic models for data validation
- **utils/**: Helper functions (AWS SDK wrappers, logging, etc.)
- **validators/**: Custom validation logic

## Environment Variables

Required environment variables for Lambda functions:
- `ENVIRONMENT` - Deployment environment (dev/staging/prod)
- `LOG_LEVEL` - Logging level (INFO, DEBUG, etc.)
- Additional variables documented per function
