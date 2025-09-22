#!/bin/bash
# content_engine_v2/content_tools/init_content.sh
# Purpose: Initialize new content task with git branch
# Related: TMOps init_feature_multi.sh pattern
# AI-hints:
# - Creates content branch
# - Sets up directory structure
# - Copies task template

set -e

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
V2_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# Source common functions
source "$SCRIPT_DIR/lib/common.sh"

# Parse arguments
CONTENT_TYPE="${1:-blog}"
CONTENT_NAME="$2"

# Validate arguments
if [[ -z "$CONTENT_NAME" ]]; then
    echo "Usage: $0 <content_type> <content_name>"
    echo "Content types: blog, tutorial, news, whitepaper, social"
    echo "Example: $0 blog ai-trends"
    exit 1
fi

# Validate content name
validate_content_name "$CONTENT_NAME"

# Print header
print_header "Content Engine V2 - Content Initialization"

echo "Content Type: $CONTENT_TYPE"
echo "Content Name: $CONTENT_NAME"
echo ""

# Get project paths
get_project_paths

# Create and checkout content branch
BRANCH_NAME="content/$CONTENT_NAME"
echo "Setting up content branch..."
ensure_content_branch "$CONTENT_NAME"

# Create content structure
echo "Creating content structure..."
CONTENT_DIR="$CONTENT_OPS_DIR/$CONTENT_NAME"
create_content_structure "$CONTENT_NAME"

# Check if task template exists
TEMPLATE_FILE="$V2_DIR/task_templates/${CONTENT_TYPE}_spec.md"
if [[ ! -f "$TEMPLATE_FILE" ]]; then
    log_warn "Template not found: $TEMPLATE_FILE"
    log_info "Creating basic task spec..."

    # Create basic task spec
    cat > "$CONTENT_DIR/TASK_SPEC.md" << 'EOF'
# Content Task Specification: CONTENT_NAME
Type: CONTENT_TYPE
Created: DATE
Status: Active
Target: 2000 words

## Global Requirements
**Topic**: [TOPIC_PLACEHOLDER]
**Audience**: [TARGET_AUDIENCE]
**Tone**: Professional yet approachable
**Keywords**: [PRIMARY_KEYWORDS]
**Target Markets**: US
**Localization Required**: FALSE

## Phase 1: Research Requirements
**Instance: Researcher**
- [ ] Find 5-7 authoritative sources
- [ ] Identify 10-15 SEO keywords
- [ ] Analyze 3 competitor articles
Output: `.content_ops/CONTENT_NAME/outputs/01_research/`

## Phase 2: Writing Requirements
**Instance: Writer**
- [ ] Compelling introduction (150-200 words)
- [ ] 3-4 body sections with examples
- [ ] Strong conclusion with CTA
Output: `.content_ops/CONTENT_NAME/outputs/02_writing/`

## Phase 3: Verification Requirements
**Instance: Verifier**
- [ ] Fact-check all claims
- [ ] Grammar and spelling check
- [ ] SEO optimization verification
Output: `.content_ops/CONTENT_NAME/outputs/03_verification/`

## Phase 4: Assembly Requirements
**Instance: Assembler**
- [ ] Merge all content seamlessly
- [ ] Add metadata and frontmatter
- [ ] Format for target platform
Output: `content/FINAL_PATH`

## Success Criteria
- Word count: 1800-2200
- All facts verified
- SEO optimized
- Ready for publication
EOF
else
    # Copy template
    cp "$TEMPLATE_FILE" "$CONTENT_DIR/TASK_SPEC.md"
fi

# Customize task spec with placeholders
sed -i "s/CONTENT_NAME/$CONTENT_NAME/g" "$CONTENT_DIR/TASK_SPEC.md"
sed -i "s/CONTENT_TYPE/$CONTENT_TYPE/g" "$CONTENT_DIR/TASK_SPEC.md"
sed -i "s/DATE/$(date -I)/g" "$CONTENT_DIR/TASK_SPEC.md"

# Determine final destination
FINAL_DEST=$(get_content_destination "$CONTENT_NAME" "$CONTENT_TYPE")
sed -i "s|FINAL_PATH|$FINAL_DEST|g" "$CONTENT_DIR/TASK_SPEC.md"

# Create routing configuration
cat > "$CONTENT_DIR/routing.yaml" << EOF
# Routing configuration for content assembly
content_name: $CONTENT_NAME
content_type: $CONTENT_TYPE
final_destination: $FINAL_DEST
filename: final.md
localized_path: ${FINAL_DEST}localized/
created: $(date -I)
branch: $BRANCH_NAME
EOF

# Track in CONTENTS.txt
track_content "$CONTENT_NAME" "active" "$BRANCH_NAME"

# Create initial checkpoint to show system is ready
create_checkpoint "$CONTENT_DIR/checkpoints/system_ready.checkpoint" \
    "ready" \
    "Content system initialized" \
    "Type: $CONTENT_TYPE, Name: $CONTENT_NAME"

# Success message
echo ""
print_header "✅ Content Task '$CONTENT_NAME' Ready!"

echo "Branch: $BRANCH_NAME"
echo "Task Spec: $CONTENT_DIR/TASK_SPEC.md"
echo "Routing: $CONTENT_DIR/routing.yaml"
echo "Final Destination: $FINAL_DEST"
echo ""
echo "Next steps:"
echo "1. Edit task specification:"
echo "   vim $CONTENT_DIR/TASK_SPEC.md"
echo ""
echo "2. Open Claude Code instances (manually):"
echo "   Terminal 1: cd $V2_DIR && claude  # Orchestrator"
echo "   Terminal 2: cd $V2_DIR && claude  # Researcher"
echo "   Terminal 3: cd $V2_DIR && claude  # Writer"
echo "   Terminal 4: cd $V2_DIR && claude  # Verifier"
echo "   Terminal 5: cd $V2_DIR && claude  # Assembler"
echo ""
echo "3. Paste instance instructions from:"
echo "   $V2_DIR/instance_instructions/"
echo ""
echo "4. Start orchestration:"
echo "   You → Orchestrator: '[BEGIN]: Start content creation for $CONTENT_NAME'"