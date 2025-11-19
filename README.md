# Gerrit Stacked Commits Demo

A hands-on demonstration of managing stacked commits with Gerrit code review.

## What's Included

- **gerrit-docker/** - Docker setup for Gerrit 3.12
- **product-api-demo/** - Sample Node.js API for the demo
- **scripts/** - Helper scripts for managing the demo

## Quick Start

### 1. Start Gerrit

```bash
./scripts/bootstrap-gerrit.sh
```

### 2. Create Project

After Gerrit starts, run in another terminal:

```bash
./gerrit-docker/init-scripts/setup-project.sh <password> product-api-demo
```

### 3. Reset (Clean Install)

```bash
./scripts/reset-gerrit.sh
```

## Demo Scenario

The demo shows how to work with stacked commits in Gerrit:

1. Create multiple dependent commits on master
2. Push them as a stack to Gerrit
3. Receive code review feedback on a middle commit
4. Modify the middle commit
5. Resolve conflicts in dependent commits
6. Push updated stack

## Gerrit Access

- **Web UI:** http://localhost:8080
- **SSH:** ssh://localhost:29418
- **Auth:** Development mode (any username works)
