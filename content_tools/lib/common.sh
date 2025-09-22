#!/usr/bin/env bash
# content_engine_v2/content_tools/lib/common.sh
# Purpose: Shared functions for content engine operations
# Related: Adapted from TMOps common.sh
# AI-hints:
# - Core functions for content task management
# - Checkpoint coordination
# - Branch management for content tasks

# Color codes for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly NC='\033[0m' # No Color

# Logging functions
log_info() {
    echo -e "${BLUE}[INFO]${NC} $1" >&2
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1" >&2
}

log_warn() {
    echo -e "${YELLOW}[WARN]${NC} $1" >&2
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1" >&2
}

# Error handling
error_exit() {
    log_error "$1"
    exit "${2:-1}"
}

# Validate content name (adapted from feature validation)
validate_content_name() {
    local content="$1"
    if [[ ! "$content" =~ ^[a-z0-9-]{3,30}$ ]]; then
        error_exit "Content names must be 3-30 characters long, only lowercase letters, numbers, and hyphens. Example: ai-trends, blog-post-1, tutorial-v2"
    fi
}

# Get project paths (adapted for content engine)
get_project_paths() {
    # If paths are already set, don't recalculate them
    if [[ -n "${PROJECT_ROOT:-}" ]]; then
        return 0
    fi

    # Find the content_tools directory by looking for common.sh
    local common_sh_path="${BASH_SOURCE[0]}"
    local tools_dir="$(cd "$(dirname "$common_sh_path")/.." && pwd)"

    # V2 directory is parent of content_tools
    V2_DIR="$(cd "$tools_dir/.." && pwd)"

    # Project root is parent of content_engine_v2
    PROJECT_ROOT="$(cd "$V2_DIR/.." && pwd)"
    CONTENT_OPS_DIR="$V2_DIR/.content_ops"

    # Export these so they persist across function calls
    export PROJECT_ROOT
    export V2_DIR
    export CONTENT_OPS_DIR

    # Set instructions directory
    export INSTRUCTIONS_DIR="$V2_DIR/instance_instructions"
}

# Atomic checkpoint creation with proper error handling
create_checkpoint() {
    local checkpoint_path="$1"
    local status="${2:-complete}"
    local message="${3:-Checkpoint created}"
    local details="${4:-}"

    if [[ -z "$checkpoint_path" ]]; then
        error_exit "Checkpoint path required"
    fi

    # Create checkpoint directory if it doesn't exist
    local checkpoint_dir
    checkpoint_dir="$(dirname "$checkpoint_path")"
    mkdir -p "$checkpoint_dir"

    # Use temporary file for atomic operation
    local tmp_file
    tmp_file=$(mktemp)
    {
        echo "TIMESTAMP=$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
        echo "STATUS=$status"
        echo "MESSAGE=$message"
        if [[ -n "$details" ]]; then
            echo "DETAILS=$details"
        fi
    } > "$tmp_file"

    # Atomic move
    if ! mv "$tmp_file" "$checkpoint_path"; then
        rm -f "$tmp_file"
        error_exit "Failed to create checkpoint: $checkpoint_path"
    fi

    log_success "Created checkpoint: $(basename "$checkpoint_path")"
}

# Check if checkpoint exists and is valid
checkpoint_exists() {
    local checkpoint_path="$1"
    [[ -f "$checkpoint_path" && -s "$checkpoint_path" ]]
}

# Read checkpoint status
get_checkpoint_status() {
    local checkpoint_path="$1"
    if checkpoint_exists "$checkpoint_path"; then
        grep "^STATUS=" "$checkpoint_path" | cut -d'=' -f2-
    else
        echo "not_found"
    fi
}

# Ensure content branch exists and is checked out
ensure_content_branch() {
    local content="$1"
    local branch_name="content/$content"

    log_info "Setting up content branch: $branch_name"

    if git show-ref --verify --quiet "refs/heads/$branch_name"; then
        log_info "Checking out existing branch: $branch_name"
        git checkout "$branch_name" || error_exit "Failed to checkout branch: $branch_name"
    else
        log_info "Creating new branch: $branch_name"
        git checkout -b "$branch_name" || error_exit "Failed to create branch: $branch_name"
    fi
}

# Create content directory structure
create_content_structure() {
    local content="$1"

    get_project_paths

    local content_dir="$CONTENT_OPS_DIR/$content"

    # Create directory structure
    mkdir -p "$content_dir"/{checkpoints,logs}
    mkdir -p "$content_dir/outputs"/{01_research,02_writing,03_verification,04_assembly}
    mkdir -p "$content_dir/outputs"/{05_localization,06_compliance}

    log_success "Created content structure: $content_dir"

    # Return paths for caller
    echo "CONTENT_DIR=$content_dir"
}

# Track content in CONTENTS.txt
track_content() {
    local content="$1"
    local status="${2:-active}"
    local branch="${3:-content/$content}"

    get_project_paths
    mkdir -p "$CONTENT_OPS_DIR"
    echo "$content:$status:$(date -Iseconds):$branch" >> "$CONTENT_OPS_DIR/CONTENTS.txt"
}

# Print formatted header
print_header() {
    local title="$1"
    local width=50

    echo "═══════════════════════════════════════════════════"
    printf "  %-${width}s\n" "$title"
    echo "═══════════════════════════════════════════════════"
    echo ""
}

# Validate required tools are available
check_dependencies() {
    local tools=("git" "mktemp")
    local missing=()

    for tool in "${tools[@]}"; do
        if ! command -v "$tool" >/dev/null 2>&1; then
            missing+=("$tool")
        fi
    done

    if [[ ${#missing[@]} -gt 0 ]]; then
        error_exit "Missing required tools: ${missing[*]}"
    fi
}

# Get content type from task spec
get_content_type() {
    local task_spec="$1"
    if [[ -f "$task_spec" ]]; then
        grep "^Type:" "$task_spec" | cut -d':' -f2 | tr -d ' '
    else
        echo "unknown"
    fi
}

# Determine final content destination based on type
get_content_destination() {
    local content_name="$1"
    local content_type="$2"
    local date_stamp=$(date +%Y%m%d)

    case "$content_type" in
        blog)
            echo "content/articles/${date_stamp}-${content_name}/"
            ;;
        tutorial)
            echo "content/tutorials/${content_name}/"
            ;;
        news)
            echo "content/news/${date_stamp}-${content_name}/"
            ;;
        whitepaper)
            echo "content/whitepapers/${content_name}/"
            ;;
        social)
            echo "content/social/${date_stamp}-${content_name}/"
            ;;
        *)
            echo "content/misc/${content_name}/"
            ;;
    esac
}