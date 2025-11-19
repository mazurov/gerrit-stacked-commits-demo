# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a demo project for Gerrit stacked commits workflow. It includes:
- A Docker setup for Gerrit 3.12
- A sample Node.js Product API for demonstrating the workflow
- Step-by-step documentation for the demo scenario

## Common Commands

### Gerrit Management

```bash
# Start Gerrit (with live logs)
./scripts/bootstrap-gerrit.sh

# Reset Gerrit (delete all data)
./scripts/reset-gerrit.sh

# Create a project in Gerrit
./gerrit-docker/init-scripts/setup-project.sh <admin-password> <project-name>
```

### Product API Demo

```bash
cd product-api-demo

# Install dependencies
npm install

# Start the server
npm start

# Run tests
npm test
```

## Architecture

### Directory Structure

- `gerrit-docker/` - Docker Compose setup for Gerrit 3.12 with development auth mode
- `product-api-demo/` - Express.js API used as example code for the demo
- `scripts/` - Shell scripts with shared utilities in `common.sh`
- `docs/` - Step-by-step demo walkthrough (STEP-0 through STEP-5)

### Scripts Architecture

All scripts in `scripts/` source `common.sh` which provides:
- Colored logging functions (`log_info`, `log_success`, `log_warning`, `log_error`)
- Header/footer display functions
- Docker and docker-compose checks
- Gerrit container status checks
- Common path variables (`SCRIPT_DIR`, `PROJECT_ROOT`, `GERRIT_DIR`)

### Gerrit Configuration

Uses `DEVELOPMENT_BECOME_ANY_ACCOUNT` auth type - any username works without password in the UI.

## Demo Flow

The demo demonstrates modifying a middle commit in a stack and resolving conflicts:

1. **STEP-0**: Setup project with all features in one commit
2. **STEP-1**: Split into 5 stacked commits on master
3. **STEP-2**: Push stack to Gerrit as change chain
4. **STEP-3**: Receive code review feedback on middle commit
5. **STEP-4**: Modify the middle commit (causes conflict in top commit)
6. **STEP-5**: Resolve conflict and push updated stack
