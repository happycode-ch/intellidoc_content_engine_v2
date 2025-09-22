# content_engine_v2/task_templates/tutorial_spec.md
**Purpose**: Define template for tutorial content creation with exercises (5 instances)
**Related**: content_engine_v2/agent_modules/, content_engine_v2/CLAUDE.md
**AI-hints**:
- Template for step-by-step guides with exercises
- Includes code examples and solutions
- Progressive learning structure with exercises

# Content Task Template: tutorial
Version: 1.0.0
Type: tutorial
Instances: 5
Estimated_Time: 60

## Metadata Block (XML)
<template_metadata>
  <type>tutorial</type>
  <version>1.0.0</version>
  <instances_required>
    <instance role="orchestrator" mandatory="true"/>
    <instance role="researcher" mandatory="true"/>
    <instance role="writer" mandatory="true"/>
    <instance role="verifier" mandatory="true"/>
    <instance role="assembler" mandatory="true"/>
    <instance role="localizer" mandatory="false" condition="swiss_content"/>
    <instance role="compliance_checker" mandatory="false" condition="swiss_content"/>
  </instances_required>
  <estimated_duration>60</estimated_duration>
  <checkpoint_chain>
    <checkpoint name="orchestrator_ready" triggers="researcher"/>
    <checkpoint name="research_complete" triggers="writer"/>
    <checkpoint name="writing_complete" triggers="verifier"/>
    <checkpoint name="verification_complete" triggers="assembler"/>
    <checkpoint name="assembly_complete" triggers="localizer|delivery"/>
    <checkpoint name="localization_complete" triggers="compliance_checker"/>
    <checkpoint name="compliance_verified" triggers="delivery"/>
  </checkpoint_chain>
</template_metadata>

## Global Requirements (Markdown)
**Topic**: CONTENT_NAME
**Word Count**: 2500-3500
**Audience**: Developers and technical learners
**Tone**: Educational and encouraging
**Keywords**: To be researched based on topic
**Deadline**: DATE plus 3 hours
**Target Markets**: US
**Localization Required**: FALSE
**Languages**: EN

### Content Goals
- Primary objective: Teach CONTENT_NAME through hands-on practice
- Secondary objectives: Build skills progressively, provide working examples
- Success metrics: Completion rate, exercise submissions, learner feedback

### Tutorial Structure Requirements
- Prerequisites clearly stated
- Learning objectives defined
- Step-by-step progression
- 3-5 exercises with solutions
- Code examples that can be run
- Troubleshooting section

### Localization Requirements (if applicable)
- Swiss German: FALSE - Zurich/Bern dialect
- Swiss French: FALSE - Romandie variant
- Swiss Italian: FALSE - Ticino dialect
- Compliance check: FALSE - FINMA/Data protection

## Phase 1: Research & Planning
**Owner**: Researcher
**Estimated Time**: 12
**Dependencies**: none

### Instructions (Natural Language)
Research and plan the tutorial structure:
- Identify prerequisite knowledge and tools needed
- Research common learning patterns for CONTENT_NAME
- Find 5-7 reference implementations and examples
- Identify common pitfalls and errors beginners face
- Define clear learning objectives and outcomes
- Map out logical progression of concepts

### Execution Block (XML)
<phase_execution>
  <phase_id>1</phase_id>
  <instance>researcher</instance>
  <trigger>
    <wait_for>orchestrator_ready</wait_for>
    <timeout>720</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/research/source-gatherer.md</module>
    <module>agent_modules/research/audience-profiler.md</module>
    <module>agent_modules/planning/outline-builder.md</module>
    <module>agent_modules/writing/step-sequencer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/TASK_SPEC.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/research/</directory>
    <required_files>
      <file type="markdown">prerequisites.md</file>
      <file type="json">learning_objectives.json</file>
      <file type="markdown">tutorial_outline.md</file>
      <file type="json">concept_progression.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>research_complete</create_checkpoint>
    <log_entry>Phase 1 complete: Tutorial structure planned</log_entry>
  </completion>
</phase_execution>

## Phase 2: Content Creation
**Owner**: Writer
**Estimated Time**: 20
**Dependencies**: research_complete

### Instructions (Natural Language)
Write the complete tutorial content:
- Write engaging introduction with clear learning objectives
- Create step-by-step instructions for each concept
- Write clear explanations for each step
- Develop 3-5 progressive exercises
- Create working code examples with comments
- Write solutions with detailed explanations
- Include troubleshooting tips and common errors
- Add summary and next steps section

### Execution Block (XML)
<phase_execution>
  <phase_id>2</phase_id>
  <instance>writer</instance>
  <trigger>
    <wait_for>research_complete</wait_for>
    <timeout>1200</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/writing/intro-writer.md</module>
    <module>agent_modules/writing/body-writer.md</module>
    <module>agent_modules/writing/code-example-writer.md</module>
    <module>agent_modules/writing/exercise-designer.md</module>
    <module>agent_modules/writing/solution-provider.md</module>
    <module>agent_modules/writing/concept-explainer.md</module>
    <module>agent_modules/writing/error-handler.md</module>
    <module>agent_modules/writing/command-demonstrator.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/research/tutorial_outline.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/learning_objectives.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/concept_progression.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/writing/</directory>
    <required_files>
      <file type="markdown">tutorial_content.md</file>
      <file type="markdown">exercises.md</file>
      <file type="markdown">solutions.md</file>
      <file type="json">code_examples.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>writing_complete</create_checkpoint>
    <log_entry>Phase 2 complete: Tutorial content written</log_entry>
  </completion>
</phase_execution>

## Phase 3: Verification & Testing
**Owner**: Verifier
**Estimated Time**: 15
**Dependencies**: writing_complete

### Instructions (Natural Language)
Verify tutorial quality and test all code:
- Test all code examples for correctness
- Verify exercise difficulty progression
- Check solution completeness and accuracy
- Validate step-by-step instructions clarity
- Ensure prerequisites are sufficient
- Test commands and installation steps
- Check for technical accuracy
- Verify learning objectives are met

### Execution Block (XML)
<phase_execution>
  <phase_id>3</phase_id>
  <instance>verifier</instance>
  <trigger>
    <wait_for>writing_complete</wait_for>
    <timeout>900</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/verification/fact-verifier.md</module>
    <module>agent_modules/verification/grammar-checker.md</module>
    <module>agent_modules/verification/readability-scorer.md</module>
    <module>agent_modules/verification/flow-optimizer.md</module>
    <module>agent_modules/verification/api-documenter.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/writing/tutorial_content.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/exercises.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/solutions.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/code_examples.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/verification/</directory>
    <required_files>
      <file type="markdown">verified_tutorial.md</file>
      <file type="json">code_test_results.json</file>
      <file type="markdown">improvements.md</file>
      <file type="json">quality_report.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>verification_complete</create_checkpoint>
    <log_entry>Phase 3 complete: Tutorial verified and tested</log_entry>
  </completion>
</phase_execution>

## Phase 4: Final Assembly
**Owner**: Assembler
**Estimated Time**: 13
**Dependencies**: verification_complete

### Instructions (Natural Language)
Assemble the complete tutorial package:
- Integrate all improvements from verification
- Format tutorial with proper sections and navigation
- Package exercises separately for practice
- Create solution guide with explanations
- Generate quick reference card
- Add supplementary resources and links
- Create progress tracking checklist
- Package all code examples in runnable format

### Execution Block (XML)
<phase_execution>
  <phase_id>4</phase_id>
  <instance>assembler</instance>
  <trigger>
    <wait_for>verification_complete</wait_for>
    <timeout>780</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/assembly/content-assembler-agent.md</module>
    <module>agent_modules/visual/diagram-sketcher.md</module>
    <module>agent_modules/distribution/content-atomizer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/verification/verified_tutorial.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/verification/improvements.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/exercises.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/solutions.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/final/</directory>
    <required_files>
      <file type="markdown">complete_tutorial.md</file>
      <file type="markdown">exercises_workbook.md</file>
      <file type="markdown">solutions_guide.md</file>
      <file type="markdown">quick_reference.md</file>
      <file type="json">code_repository.json</file>
      <file type="markdown">progress_checklist.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>assembly_complete</create_checkpoint>
    <log_entry>Phase 4 complete: Tutorial package assembled</log_entry>
  </completion>
</phase_execution>

## Phase 5: Swiss Localization (Optional)
**Owner**: Localizer
**Estimated Time**: 20
**Dependencies**: assembly_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Localize tutorial for Swiss markets:
- Translate tutorial content to requested languages
- Adapt technical terminology for Swiss conventions
- Localize code comments and variable names appropriately
- Convert units, formats to Swiss standards
- Ensure examples use Swiss-relevant contexts

### Execution Block (XML)
<phase_execution>
  <phase_id>5</phase_id>
  <instance>localizer</instance>
  <trigger>
    <wait_for>assembly_complete</wait_for>
    <condition>swiss_content</condition>
    <timeout>1200</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/localization/swiss-german-translator.md</module>
    <module>agent_modules/localization/swiss-french-translator.md</module>
    <module>agent_modules/localization/swiss-italian-translator.md</module>
    <module>agent_modules/localization/swiss-language-verifier.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/final/complete_tutorial.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/final/exercises_workbook.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/localization/</directory>
    <required_files>
      <file type="markdown">tutorial_de-ch.md</file>
      <file type="markdown">tutorial_fr-ch.md</file>
      <file type="markdown">tutorial_it-ch.md</file>
      <file type="json">localization_report.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>localization_complete</create_checkpoint>
    <log_entry>Phase 5 complete: Tutorial localized</log_entry>
  </completion>
</phase_execution>

## Output Specifications (XML)
<output_specifications>
  <final_outputs>
    <output>
      <name>complete_tutorial</name>
      <path>content/tutorials/DATE-CONTENT_NAME/tutorial.md</path>
      <format>markdown</format>
      <requirements>
        <word_count min="2500" max="3500"/>
        <sections min="5" max="8"/>
        <code_examples min="5"/>
        <exercises min="3" max="5"/>
      </requirements>
    </output>
    <output>
      <name>exercises_workbook</name>
      <path>content/tutorials/DATE-CONTENT_NAME/exercises.md</path>
      <format>markdown</format>
    </output>
    <output>
      <name>solutions_guide</name>
      <path>content/tutorials/DATE-CONTENT_NAME/solutions.md</path>
      <format>markdown</format>
    </output>
    <output>
      <name>quick_reference</name>
      <path>content/tutorials/DATE-CONTENT_NAME/reference.md</path>
      <format>markdown</format>
    </output>
    <output>
      <name>code_repository</name>
      <path>content/tutorials/DATE-CONTENT_NAME/code/</path>
      <format>directory</format>
    </output>
  </final_outputs>
</output_specifications>

## Quality Gates (Markdown)

### Phase 1: Research Gate
- [ ] Prerequisites clearly identified
- [ ] Learning objectives measurable and specific
- [ ] Concept progression logical and tested
- [ ] Reference examples validated
- [ ] Common pitfalls documented

### Phase 2: Writing Gate
- [ ] Introduction sets clear expectations
- [ ] Each step includes why and how
- [ ] Code examples are complete and runnable
- [ ] Exercises progressively build skills
- [ ] Solutions thoroughly explained
- [ ] Troubleshooting covers common issues

### Phase 3: Verification Gate
- [ ] All code tested and working
- [ ] Instructions follow logical sequence
- [ ] Technical accuracy verified
- [ ] Readability appropriate for audience
- [ ] Learning objectives achievable

### Phase 4: Assembly Gate
- [ ] Tutorial flows smoothly
- [ ] All components properly linked
- [ ] Code repository organized
- [ ] Quick reference comprehensive
- [ ] Progress tracking clear

### Phase 5: Localization Gate (Swiss Content Only)
- [ ] Technical terms correctly translated
- [ ] Code comments localized appropriately
- [ ] Examples use local context
- [ ] Cultural appropriateness verified
- [ ] Format standards applied

## Error Handlers (XML)
<error_handlers>
  <handler trigger="checkpoint_timeout">
    <action>log_warning</action>
    <action>notify_orchestrator</action>
    <retry attempts="1" delay="300"/>
  </handler>
  <handler trigger="code_test_failed">
    <action>log_error</action>
    <action>request_code_fix</action>
    <action>rerun_tests</action>
  </handler>
  <handler trigger="missing_required_output">
    <action>log_error</action>
    <action>create_checkpoint error_phase</action>
    <action>halt_pipeline</action>
  </handler>
  <handler trigger="quality_gate_failed">
    <action>request_revision</action>
    <action>loop_phase max_attempts="2"/>
  </handler>
</error_handlers>