# content_engine_v2/CLAUDE.md
# Purpose: Content Engine V2 documentation and navigation
# Related: ../CLAUDE.md, ../agents/CLAUDE.md
# AI-hints:
# - TMOps-style content creation system
# - Sequential instance orchestration
# - 46 agents organized as modules

# Content Engine V2 - TMOps-Style Orchestration

## System Overview
Content Engine V2 transforms the parallel XML-based agent system into a sequential instance-based orchestration system, mirroring TMOps patterns for content creation.

## Key Differences from V1
| Aspect | V1 (Current) | V2 (This System) |
|--------|--------------|------------------|
| Execution | Parallel agents | Sequential instances |
| Coordination | XML blocks | Checkpoints |
| Control | Automated | Human-coordinated |
| Branches | None | content/<name> |
| Visibility | Limited | Full transparency |

## Architecture

### Instance Roles (7 total)
1. **Orchestrator** - Plans and routes content
2. **Researcher** - Gathers information
3. **Writer** - Creates content draft
4. **Verifier** - Quality assurance
5. **Assembler** - Final consolidation
6. **Localizer** - Swiss translations (optional)
7. **Compliance Checker** - Swiss compliance (optional)

### Directory Structure
```
content_engine_v2/
├── .content_ops/                # Runtime artifacts
│   ├── [content-name]/         # Per-content workspace
│   │   ├── TASK_SPEC.md       # Content requirements
│   │   ├── routing.yaml       # Destination config
│   │   ├── checkpoints/       # Phase markers
│   │   ├── outputs/           # Phase outputs
│   │   └── logs/              # Instance logs
│   └── CONTENTS.txt            # Active content tracking
├── content_tools/              # Management scripts
│   ├── init_content.sh        # Initialize content
│   ├── cleanup_content.sh     # Archive and clean
│   └── lib/
│       └── common.sh          # Shared functions
├── instance_instructions/      # Role definitions (7)
├── agent_modules/              # 46 agents organized
│   ├── research/              # 7 agents
│   ├── writing/               # 11 agents
│   ├── verification/          # 10 agents
│   ├── assembly/              # 1 agent
│   ├── localization/          # 5 agents
│   ├── planning/              # 3 agents
│   ├── distribution/          # 4 agents
│   └── visual/                # 5 agents
└── task_templates/            # Content type specs
```

## Quick Start

### 1. Initialize Content
```bash
./content_tools/init_content.sh blog "ai-trends"
# Creates branch: content/ai-trends
# Sets up .content_ops/ai-trends/
```

### 2. Launch Instances (Manual)
Open 5-7 terminals and start Claude in each:
```bash
Terminal 1: cd content_engine_v2 && claude  # Orchestrator
Terminal 2: cd content_engine_v2 && claude  # Researcher
Terminal 3: cd content_engine_v2 && claude  # Writer
Terminal 4: cd content_engine_v2 && claude  # Verifier
Terminal 5: cd content_engine_v2 && claude  # Assembler
Terminal 6: cd content_engine_v2 && claude  # Localizer (Swiss)
Terminal 7: cd content_engine_v2 && claude  # Compliance (Swiss)
```

### 3. Paste Instructions
Copy full content from `instance_instructions/[role].md` to each instance

### 4. Coordinate Workflow
```
You → Orchestrator: "[BEGIN]: Start content creation for ai-trends"
Orchestrator → You: "[ORCHESTRATOR] READY: Researcher can begin"

You → Researcher: "[BEGIN]: Start research phase"
Researcher → You: "[RESEARCHER] COMPLETE: Research outputs ready"

[Continue through all phases...]
```

### 5. Clean Up
```bash
./content_tools/cleanup_content.sh ai-trends
# Archives content, deletes branch, returns to main
```

## Workflow Sequence

### Standard Flow (US Content)
1. **Orchestrator** creates plan and routing
2. **Researcher** gathers sources and keywords
3. **Writer** creates content sections
4. **Verifier** checks quality and facts
5. **Assembler** merges into final document

### Swiss Flow (Additional)
6. **Localizer** translates to DE/FR/IT
7. **Compliance Checker** verifies Swiss standards

## Checkpoint System
Each instance creates a checkpoint when complete:
```
orchestrator_ready.checkpoint    → Triggers Researcher
research_complete.checkpoint     → Triggers Writer
writing_complete.checkpoint       → Triggers Verifier
verification_complete.checkpoint  → Triggers Assembler
assembly_complete.checkpoint      → Triggers Localizer (if needed)
localization_complete.checkpoint → Triggers Compliance (if needed)
compliance_verified.checkpoint   → Content complete
```

## Content Types Supported
- **blog** - Articles (2000 words)
- **tutorial** - Step-by-step guides
- **news** - Rapid news articles
- **whitepaper** - Long-form (5000+ words)
- **social** - Multi-platform content

## Output Locations
Final content written to:
- Blog: `content/articles/YYYYMMDD-topic/final.md`
- Tutorial: `content/tutorials/topic/final.md`
- News: `content/news/YYYYMMDD-topic/final.md`
- Whitepaper: `content/whitepapers/topic/final.md`
- Swiss: `[above]/localized/final_[de|fr|it]-CH.md`

## Human Coordination Protocol

### Commands You Send
- `[BEGIN]` - Start a phase
- `[CONFIRMED]` - Acknowledge completion
- `[SKIP]` - Skip optional phase
- `[ABORT]` - Stop everything

### Responses You Receive
- `[ROLE] WAITING` - Ready for instruction
- `[ROLE] READY` - Next phase can start
- `[ROLE] COMPLETE` - Phase finished
- `[ROLE] ERROR` - Problem occurred

## Common Operations

### Check Active Content
```bash
cat .content_ops/CONTENTS.txt
```

### View Checkpoints
```bash
ls -la .content_ops/[name]/checkpoints/
```

### Monitor Progress
```bash
tail -f .content_ops/[name]/logs/*.log
```

### Verify Branch
```bash
git branch --show-current
# Should show: content/[name]
```

## Troubleshooting

### Instance Can't Find Checkpoint
- Verify correct branch: `git branch --show-current`
- Check checkpoint exists: `ls .content_ops/[name]/checkpoints/`
- Ensure previous phase completed

### Wrong Branch
```bash
git checkout content/[name]
```

### Clean Up Failed
```bash
git checkout main
git branch -D content/[name]
rm -rf .content_ops/[name]
```

## Best Practices
1. **One content at a time** - Complete before starting next
2. **Verify branches** - All instances on same branch
3. **Wait for completion** - Don't rush phases
4. **Check outputs** - Verify each phase's work
5. **Archive regularly** - Clean up completed content

## Differences from TMOps
- Content creation vs feature development
- 7 instances vs 4 instances
- Optional localization phases
- Content routing configuration
- Different checkpoint names

## Migration from V1
V1 continues to work independently. To migrate:
1. Complete any V1 content in progress
2. Start using V2 for new content
3. V1 agents remain available as modules

## Performance Expectations
- Research: 10-15 minutes
- Writing: 15-20 minutes
- Verification: 5-10 minutes
- Assembly: 5 minutes
- Localization: 10-15 minutes
- Total: 45-75 minutes (with Swiss)

## Notes
- System is fully manual (no automation)
- Human coordinates all handoffs
- Checkpoints ensure sequence
- Branches isolate content work
- Archives preserve all outputs

---
*Content Engine V2 - Sequential orchestration for quality content*