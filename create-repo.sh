#!/bin/bash
# Script to create GitHub repository and push code

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

REPO_NAME="seo-web-design-agency"
GITHUB_USER="sitesurge2026"
REPO_DESCRIPTION="Web Design & Branding to Fuel Your Growth - SiteSurge website"

echo -e "${YELLOW}Creating GitHub repository: ${REPO_NAME}${NC}"

# Check if token is provided as argument
if [ -z "$1" ]; then
    echo -e "${YELLOW}Usage: ./create-repo.sh YOUR_GITHUB_TOKEN${NC}"
    echo ""
    echo "To get a token:"
    echo "1. Go to https://github.com/settings/tokens"
    echo "2. Click 'Generate new token (classic)'"
    echo "3. Select 'repo' scope"
    echo "4. Copy the token and run: ./create-repo.sh YOUR_TOKEN"
    exit 1
fi

GITHUB_TOKEN="$1"

# Create repository via GitHub API
echo "Creating repository..."
RESPONSE=$(curl -s -w "\n%{http_code}" -X POST \
  -H "Accept: application/vnd.github.v3+json" \
  -H "Authorization: token ${GITHUB_TOKEN}" \
  https://api.github.com/user/repos \
  -d "{\"name\":\"${REPO_NAME}\",\"description\":\"${REPO_DESCRIPTION}\",\"private\":false}")

HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')

if [ "$HTTP_CODE" = "201" ]; then
    echo -e "${GREEN}✓ Repository created successfully!${NC}"
    
    # Add remote and push
    echo "Setting up remote..."
    git remote remove origin 2>/dev/null
    git remote add origin "git@github.com:${GITHUB_USER}/${REPO_NAME}.git"
    
    echo "Pushing code..."
    git add .
    git commit -m "Initial commit: SiteSurge website" 2>/dev/null || echo "No changes to commit"
    git branch -M main
    git push -u origin main
    
    echo -e "${GREEN}✓ Done! Repository: https://github.com/${GITHUB_USER}/${REPO_NAME}${NC}"
else
    echo -e "${YELLOW}Error creating repository:${NC}"
    echo "$BODY" | python3 -m json.tool 2>/dev/null || echo "$BODY"
    exit 1
fi
