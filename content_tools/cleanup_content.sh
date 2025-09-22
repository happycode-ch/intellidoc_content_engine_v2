#!/bin/bash
# content_engine_v2/content_tools/cleanup_content.sh
# Purpose: Archive content and clean up branch
# Related: TMOps cleanup pattern
# AI-hints:
# - Archives content outputs
# - Returns to main branch
# - Deletes content branch

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
V2_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# Source common functions
source "$SCRIPT_DIR/lib/common.sh"

# Parse arguments
CONTENT_NAME="$1"

if [[ -z "$CONTENT_NAME" ]]; then
    echo "Usage: $0 <content_name>"
    echo "Example: $0 ai-trends"
    exit 1
fi

# Validate content name
validate_content_name "$CONTENT_NAME"

# Print header
print_header "Content Engine V2 - Content Cleanup"

echo "Content Name: $CONTENT_NAME"
echo ""

# Get project paths
get_project_paths

BRANCH_NAME="content/$CONTENT_NAME"
CONTENT_DIR="$CONTENT_OPS_DIR/$CONTENT_NAME"

# Check if content exists
if [[ ! -d "$CONTENT_DIR" ]]; then
    log_error "Content not found: $CONTENT_NAME"
    exit 1
fi

# Check for uncommitted changes
if ! git diff-index --quiet HEAD --; then
    log_error "Uncommitted changes detected. Commit or stash first."
    echo "Run: git status"
    exit 1
fi

# Get current branch
CURRENT_BRANCH=$(git branch --show-current)

# Archive content outputs
if [[ -d "$CONTENT_DIR" ]]; then
    ARCHIVE_DIR="$CONTENT_OPS_DIR/.archive"
    ARCHIVE_NAME="$(date +%Y%m%d-%H%M%S)-$CONTENT_NAME"
    ARCHIVE_PATH="$ARCHIVE_DIR/$ARCHIVE_NAME"

    log_info "Archiving content..."
    mkdir -p "$ARCHIVE_DIR"
    mv "$CONTENT_DIR" "$ARCHIVE_PATH"
    log_success "Archived to: $ARCHIVE_PATH"
fi

# Return to main branch
log_info "Returning to main branch..."
git checkout main

# Delete content branch if we're not on it
if [[ "$CURRENT_BRANCH" == "$BRANCH_NAME" ]]; then
    log_info "Branch switched, now deleting: $BRANCH_NAME"
    git branch -D "$BRANCH_NAME" 2>/dev/null || log_warn "Branch already deleted"
else
    log_info "Deleting branch: $BRANCH_NAME"
    git branch -D "$BRANCH_NAME" 2>/dev/null || log_warn "Branch already deleted"
fi

# Remove from tracking
if [[ -f "$CONTENT_OPS_DIR/CONTENTS.txt" ]]; then
    sed -i "/$CONTENT_NAME:active/d" "$CONTENT_OPS_DIR/CONTENTS.txt" 2>/dev/null || true
    log_success "Removed from active content list"
fi

# Success message
echo ""
print_header "✅ Content Task '$CONTENT_NAME' Cleaned Up"

echo "Archive Location: $ARCHIVE_PATH"
echo "Branch Deleted: $BRANCH_NAME"
echo "Current Branch: main"
echo ""
echo "Content has been archived and can be restored from:"
echo "  $ARCHIVE_PATH"
echo ""
echo "To start a new content task:"
echo "  ./content_tools/init_content.sh <type> <name>"