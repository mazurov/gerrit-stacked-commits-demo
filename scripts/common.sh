#!/bin/bash

# Common functions and variables for Gerrit demo scripts

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get directories
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
GERRIT_DIR="$PROJECT_ROOT/gerrit-docker"

# Logging functions
log_info() {
    echo -e "${BLUE}$1${NC}"
}

log_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

log_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

log_error() {
    echo -e "${RED}❌ $1${NC}"
}

log_header() {
    echo -e "${BLUE}============================================${NC}"
    echo -e "${BLUE}  $1${NC}"
    echo -e "${BLUE}============================================${NC}"
    echo ""
}

log_footer() {
    echo ""
    echo -e "${GREEN}============================================${NC}"
    echo -e "${GREEN}  $1${NC}"
    echo -e "${GREEN}============================================${NC}"
    echo ""
}

log_separator() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Confirmation prompt
confirm() {
    local message="${1:-Are you sure?}"
    echo -e "${RED}$message (y/n)${NC}"
    read -r response
    [[ "$response" =~ ^[Yy]$ ]]
}

# Check if Docker is running
check_docker() {
    if ! docker info > /dev/null 2>&1; then
        log_error "Error: Docker is not running"
        echo -e "${YELLOW}Please start Docker Desktop and try again${NC}"
        exit 1
    fi
    log_success "Docker is running"
}

# Check if docker-compose is available
check_docker_compose() {
    if ! command -v docker-compose &> /dev/null; then
        log_error "Error: docker-compose is not installed"
        echo -e "${YELLOW}Please install docker-compose and try again${NC}"
        exit 1
    fi
    log_success "docker-compose is available"
}

# Check if Gerrit container is running
is_gerrit_running() {
    docker ps | grep -q gerrit-demo
}
