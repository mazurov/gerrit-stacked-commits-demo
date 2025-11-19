#!/bin/bash

set -e

# Source common functions
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

log_header "Gerrit Reset"

echo -e "${YELLOW}⚠️  This will delete all Gerrit data:${NC}"
echo -e "${YELLOW}   - All projects${NC}"
echo -e "${YELLOW}   - All changes/reviews${NC}"
echo -e "${YELLOW}   - All users${NC}"
echo -e "${YELLOW}   - All configuration${NC}"
echo ""

if ! confirm "Are you sure?"; then
    log_info "Cancelled."
    exit 0
fi

cd "$GERRIT_DIR"

echo ""
log_info "Stopping Gerrit container..."
docker-compose down 2>/dev/null || true
log_success "Container stopped"

log_info "Removing Gerrit volume..."
docker volume rm gerrit-docker_gerrit-data 2>/dev/null || true
log_success "Volume removed"

log_footer "Reset Complete!"

log_info "To start fresh:"
echo "  ./scripts/bootstrap-gerrit.sh"
echo ""
