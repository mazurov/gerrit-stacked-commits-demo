#!/bin/bash

# Usage: setup-project.sh <admin-password> <project-name>
# Example: setup-project.sh secret123 product-api-demo

ADMIN_PASSWORD="${1:-secret}"
PROJECT_NAME="${2:-product-api-demo}"

echo "============================================"
echo "  Gerrit Project Setup"
echo "============================================"
echo ""
echo "Project: $PROJECT_NAME"
echo "Admin user: admin"
echo ""

# Wait for Gerrit to be fully started
echo "Waiting for Gerrit to start..."
until curl -s http://localhost:8080/config/server/info > /dev/null 2>&1; do
  sleep 2
done

echo "Gerrit is up! Setting up project..."

# Create the project using Gerrit REST API with admin credentials
echo ""
echo "Creating project '$PROJECT_NAME'..."

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" \
  -u "admin:$ADMIN_PASSWORD" \
  -X PUT "http://localhost:8080/a/projects/$PROJECT_NAME" \
  -H "Content-Type: application/json" \
  -d '{
    "description": "Gerrit Stacked Commits Demo",
    "create_empty_commit": true,
    "submit_type": "MERGE_IF_NECESSARY",
    "use_contributor_agreements": false,
    "use_signed_off_by": false,
    "create_new_change_for_all_not_in_target": false,
    "require_change_id": true
  }')

if [ "$HTTP_CODE" -eq 201 ] || [ "$HTTP_CODE" -eq 200 ]; then
  echo "✅ Project '$PROJECT_NAME' created successfully!"
elif [ "$HTTP_CODE" -eq 409 ]; then
  echo "⚠️  Project '$PROJECT_NAME' already exists"
else
  echo "❌ Failed to create project (HTTP $HTTP_CODE)"
  echo "   Make sure the admin password is correct"
  exit 1
fi

echo ""
echo "============================================"
echo "  Setup Complete!"
echo "============================================"
echo ""
echo "🌐 Gerrit UI: http://localhost:8080"
echo "📦 Project: $PROJECT_NAME"
echo "👤 Admin: admin / $ADMIN_PASSWORD"
echo ""
