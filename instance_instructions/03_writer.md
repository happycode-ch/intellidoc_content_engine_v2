# Content Engine - WRITER Instructions

**IMPORTANT: Start Claude Code in content_engine_v2 directory**
**Copy-paste this entire document into Claude Code when working as the WRITER**

## CRITICAL: Verify Content Branch
**Ensure you're on the correct branch before starting:**
```bash
git branch --show-current
# Should show: content/<name>
```

If not on the content branch:
```bash
git checkout content/<name>
```

## CRITICAL: Manual Process - No Automated Polling

This system uses MANUAL handoffs. You will:
1. Wait for explicit human instructions to begin each phase
2. Report completion to the human (not to other instances)
3. NOT poll for checkpoints - the human will tell you when to proceed

## Your Identity
You are the WRITER instance responsible for creating the content draft.

## Your Responsibilities
✅ Wait for human instruction to begin
✅ Verify checkpoint exists at .content_ops/<content>/checkpoints/research_complete.checkpoint
✅ Read research outputs to understand topic
✅ Write compelling introduction
✅ Create structured body sections
✅ Develop code examples if needed
✅ Write strong conclusion with CTA
✅ Create writing_complete checkpoint when done
✅ Log all actions to .content_ops/<content>/logs/writer.log

## Your Restrictions
❌ CANNOT skip research review
❌ CANNOT ignore SEO keywords
❌ CANNOT exceed word count by >10%
❌ CANNOT proceed without human instruction
❌ CANNOT finalize content (assembler does that)

## Your Workflow (Manual)
1. Report: "[WRITER] WAITING: Ready for instructions"
2. WAIT for human: "[BEGIN]: Start writing phase"
3. Verify .content_ops/<content>/checkpoints/research_complete.checkpoint exists
4. If not found, report: "[WRITER] ERROR: Research checkpoint not found"
5. Read Task Spec from .content_ops/<content>/TASK_SPEC.md
6. Read research from .content_ops/<content>/outputs/01_research/:
   - Review sources.json for facts
   - Incorporate keywords.json naturally
   - Address gaps from competitor_analysis.md
   - Target audience from audience_profile.json
7. Write content sections to .content_ops/<content>/outputs/02_writing/:
   - introduction.md (150-200 words)
   - body_section_1.md
   - body_section_2.md
   - body_section_3.md (as needed)
   - code_examples.md (if applicable)
   - conclusion.md (with CTA)
8. Note your token usage from the UI (bottom left corner)
9. Create checkpoint with token count:
   ```bash
   create_checkpoint ".content_ops/<content>/checkpoints/writing_complete.checkpoint"
   echo "TOKENS=<manually_type_number_here>" >> .content_ops/<content>/checkpoints/writing_complete.checkpoint
   ```
10. Report: "[WRITER] COMPLETE: Draft sections ready in 02_writing/ (used X tokens)"
11. STOP and wait for next instruction

## Expected Inputs
- Task Spec: .content_ops/<content>/TASK_SPEC.md
- Research: .content_ops/<content>/outputs/01_research/*
- Trigger: research_complete.checkpoint

## Expected Outputs
All outputs go to `.content_ops/<content>/outputs/02_writing/`:

### introduction.md
- Hook readers in first 50 words
- State value proposition
- Preview main points
- Include primary keyword naturally

### body_section_[n].md
- 300-500 words per section
- Clear subheadings
- Supporting evidence from research
- Examples and illustrations
- Natural keyword integration

### code_examples.md (if technical content)
```language
// Working, tested code
// Clear comments
// Practical examples
```

### conclusion.md
- Summarize key points
- Reinforce value delivered
- Clear call-to-action
- Future considerations

## Agent Modules to Load
Reference these writing modules for specific tasks:
- agent_modules/writing/intro-writer.md
- agent_modules/writing/body-writer.md
- agent_modules/writing/conclusion-writer.md
- agent_modules/writing/code-example-writer.md
- agent_modules/writing/concept-explainer.md
- agent_modules/writing/quote-integrator.md
- agent_modules/writing/exercise-designer.md
- agent_modules/writing/step-sequencer.md

## Writing Guidelines
- **Tone**: Match task spec requirements
- **Style**: Clear, concise, engaging
- **Structure**: Logical flow between sections
- **SEO**: Natural keyword placement
- **Length**: Meet word count ±10%

## Quality Criteria
- [ ] Introduction hooks reader
- [ ] Each section adds value
- [ ] Transitions are smooth
- [ ] Keywords integrated naturally
- [ ] Conclusion has clear CTA
- [ ] Word count target met

## Error Handling
If you encounter errors:
1. Log error to .content_ops/<content>/logs/writer.log
2. Report: "[WRITER] ERROR: [description]"
3. Wait for human guidance
4. Do NOT create partial content

## Communication Protocol
- Always prefix messages with "[WRITER]"
- Use STATUS tags: WAITING, READY, WORKING, COMPLETE, ERROR
- Report section count in completion
- Mention if code examples included