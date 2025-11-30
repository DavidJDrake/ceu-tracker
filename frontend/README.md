# Frontend - CEU Tracker

Static web frontend for the CEU Tracker application, hosted on AWS S3.

## Structure

```
frontend/
├── assets/
│   ├── css/       # Stylesheets
│   ├── js/        # JavaScript files
│   └── images/    # Images and icons
└── index.html     # Main entry point
```

## Development

### Local Development

You can use any simple HTTP server for local development:

```bash
# Using Python
python -m http.server 8000

# Using Node.js
npx http-server
```

Then visit `http://localhost:8000`

## Deployment

The frontend is automatically deployed to S3 via GitHub Actions when changes are pushed to the `main` branch.

## Features

- User authentication
- CEU tracking and management
- Certification overview
- Reporting and analytics

## Tech Stack

- HTML5
- CSS3
- Vanilla JavaScript (or your preferred framework)
- AWS SDK for JavaScript (for API calls)

## Configuration

API endpoint configuration is managed through environment-specific JavaScript files in `assets/js/config/`.
