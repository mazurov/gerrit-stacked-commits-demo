#!/bin/bash

set -e

# Source common functions
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

log_header "Gerrit Bootstrap"

# Check prerequisites
check_docker
check_docker_compose
echo ""

# Navigate to gerrit-docker directory
cd "$GERRIT_DIR"

# Check if Gerrit is already running
if is_gerrit_running; then
    log_warning "Gerrit container is already running"
    echo -e "${YELLOW}   Do you want to restart it? (y/n)${NC}"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        log_info "Stopping existing Gerrit container..."
        docker-compose down
        log_success "Stopped"
    else
        log_warning "Attaching to existing container logs..."
        log_info "Press Ctrl+C to exit (container will keep running)"
        echo ""
        docker-compose logs -f
        exit 0
    fi
fi

log_info "Starting Gerrit 3.12 with docker-compose..."
echo -e "${YELLOW}Note: This will show live logs. Press Ctrl+C to stop Gerrit.${NC}"
echo ""
log_separator
echo ""

# Run docker-compose without -d to show logs
# Use trap to handle Ctrl+C gracefully
trap 'echo -e "\n${YELLOW}Stopping Gerrit...${NC}"; docker-compose down; log_success "Gerrit stopped"; exit 0' INT

docker-compose up

# This line will only be reached if docker-compose exits normally
echo ""
log_separator
log_success "Gerrit has stopped"
