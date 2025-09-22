# content_engine_v2/task_templates/whitepaper_spec.md
**Purpose**: Define template for long-form whitepaper creation (5000+ words, 5 instances)
**Related**: content_engine_v2/agent_modules/, content_engine_v2/CLAUDE.md
**AI-hints**:
- Template for authoritative long-form content
- Deep research and comprehensive coverage
- Professional tone with citations

# Content Task Template: whitepaper
Version: 1.0.0
Type: whitepaper
Instances: 5
Estimated_Time: 120

## Metadata Block (XML)
<template_metadata>
  <type>whitepaper</type>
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
  <estimated_duration>120</estimated_duration>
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
**Word Count**: 5000-7000
**Audience**: C-suite executives, technical decision makers, industry analysts
**Tone**: Authoritative, professional, data-driven
**Keywords**: Industry-specific technical terms
**Deadline**: DATE plus 5 days
**Target Markets**: US
**Localization Required**: FALSE
**Languages**: EN

### Content Goals
- Primary objective: Establish thought leadership on CONTENT_NAME
- Secondary objectives: Influence industry decisions, generate leads, build credibility
- Success metrics: Download count, citations, lead quality, industry recognition

### Whitepaper Requirements
- Executive summary (250-300 words)
- Comprehensive problem statement
- Detailed methodology
- In-depth analysis with data
- Case studies (2-3)
- Actionable recommendations
- Professional citations
- Visual data representations

### Localization Requirements (if applicable)
- Swiss German: FALSE - Business German variant
- Swiss French: FALSE - Formal business French
- Swiss Italian: FALSE - Professional Italian
- Compliance check: FALSE - Industry regulations

## Phase 1: Deep Research & Analysis
**Owner**: Researcher
**Estimated Time**: 30
**Dependencies**: none

### Instructions (Natural Language)
Conduct comprehensive research:
- Analyze 15-20 authoritative sources (academic, industry, government)
- Gather quantitative data and statistics
- Research 3-5 relevant case studies
- Interview or quote 3-5 industry experts
- Analyze competitive landscape and existing solutions
- Research regulatory and compliance considerations
- Identify industry trends and future projections
- Create comprehensive bibliography

### Execution Block (XML)
<phase_execution>
  <phase_id>1</phase_id>
  <instance>researcher</instance>
  <trigger>
    <wait_for>orchestrator_ready</wait_for>
    <timeout>1800</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/research/source-gatherer.md</module>
    <module>agent_modules/research/competitor-analyzer.md</module>
    <module>agent_modules/research/topic-scout.md</module>
    <module>agent_modules/research/trend-spotter.md</module>
    <module>agent_modules/planning/outline-builder.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/TASK_SPEC.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/research/</directory>
    <required_files>
      <file type="json">comprehensive_research.json</file>
      <file type="markdown">case_studies.md</file>
      <file type="json">data_analysis.json</file>
      <file type="markdown">expert_insights.md</file>
      <file type="markdown">whitepaper_outline.md</file>
      <file type="markdown">bibliography.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>research_complete</create_checkpoint>
    <log_entry>Phase 1 complete: Deep research completed</log_entry>
  </completion>
</phase_execution>

## Phase 2: Comprehensive Writing
**Owner**: Writer
**Estimated Time**: 40
**Dependencies**: research_complete

### Instructions (Natural Language)
Write the complete whitepaper:
- Executive summary with key findings and recommendations
- Introduction establishing context and importance
- Problem statement with supporting data
- Literature review of existing approaches
- Methodology section explaining approach
- Detailed analysis with multiple sections
- Case studies with lessons learned
- Future outlook and trends
- Comprehensive recommendations
- Strong conclusion with call to action
- Professional appendices

### Execution Block (XML)
<phase_execution>
  <phase_id>2</phase_id>
  <instance>writer</instance>
  <trigger>
    <wait_for>research_complete</wait_for>
    <timeout>2400</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/writing/intro-writer.md</module>
    <module>agent_modules/writing/body-writer.md</module>
    <module>agent_modules/writing/conclusion-writer.md</module>
    <module>agent_modules/writing/concept-explainer.md</module>
    <module>agent_modules/writing/quote-integrator.md</module>
    <module>agent_modules/verification/api-documenter.md</module>
    <module>agent_modules/visual/chart-designer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/research/comprehensive_research.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/case_studies.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/data_analysis.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/expert_insights.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/whitepaper_outline.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/writing/</directory>
    <required_files>
      <file type="markdown">whitepaper_draft.md</file>
      <file type="markdown">executive_summary.md</file>
      <file type="json">figures_tables.json</file>
      <file type="markdown">appendices.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>writing_complete</create_checkpoint>
    <log_entry>Phase 2 complete: Whitepaper draft written</log_entry>
  </completion>
</phase_execution>

## Phase 3: Rigorous Verification
**Owner**: Verifier
**Estimated Time**: 25
**Dependencies**: writing_complete

### Instructions (Natural Language)
Thoroughly verify whitepaper quality:
- Verify all data points and statistics
- Check all citations and references
- Validate case study accuracy
- Ensure logical flow and argumentation
- Check for consistency across sections
- Verify compliance with industry standards
- Professional editing for clarity and tone
- Validate all technical claims
- Check visual elements for accuracy

### Execution Block (XML)
<phase_execution>
  <phase_id>3</phase_id>
  <instance>verifier</instance>
  <trigger>
    <wait_for>writing_complete</wait_for>
    <timeout>1500</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/verification/fact-verifier.md</module>
    <module>agent_modules/verification/grammar-checker.md</module>
    <module>agent_modules/verification/flow-optimizer.md</module>
    <module>agent_modules/verification/style-editor.md</module>
    <module>agent_modules/verification/link-validator.md</module>
    <module>agent_modules/verification/spec-writer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/writing/whitepaper_draft.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/executive_summary.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/bibliography.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/figures_tables.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/verification/</directory>
    <required_files>
      <file type="markdown">verified_whitepaper.md</file>
      <file type="json">verification_report.json</file>
      <file type="markdown">editorial_notes.md</file>
      <file type="json">citation_validation.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>verification_complete</create_checkpoint>
    <log_entry>Phase 3 complete: Whitepaper verified</log_entry>
  </completion>
</phase_execution>

## Phase 4: Professional Assembly
**Owner**: Assembler
**Estimated Time**: 25
**Dependencies**: verification_complete

### Instructions (Natural Language)
Assemble professional whitepaper package:
- Integrate all edits and improvements
- Create professional layout and formatting
- Design cover page and branding elements
- Generate table of contents
- Create list of figures and tables
- Prepare executive brief (1-page)
- Design infographic summary
- Create presentation slide deck (10-15 slides)
- Generate landing page copy
- Package for multiple formats (PDF, web, print)

### Execution Block (XML)
<phase_execution>
  <phase_id>4</phase_id>
  <instance>assembler</instance>
  <trigger>
    <wait_for>verification_complete</wait_for>
    <timeout>1500</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/assembly/content-assembler-agent.md</module>
    <module>agent_modules/visual/infographic-planner.md</module>
    <module>agent_modules/visual/thumbnail-creator.md</module>
    <module>agent_modules/distribution/content-atomizer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/verification/verified_whitepaper.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/verification/editorial_notes.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/executive_summary.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/figures_tables.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/final/</directory>
    <required_files>
      <file type="markdown">final_whitepaper.md</file>
      <file type="markdown">executive_brief.md</file>
      <file type="json">slide_deck_outline.json</file>
      <file type="markdown">landing_page_copy.md</file>
      <file type="json">infographic_spec.json</file>
      <file type="json">distribution_package.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>assembly_complete</create_checkpoint>
    <log_entry>Phase 4 complete: Whitepaper package assembled</log_entry>
  </completion>
</phase_execution>

## Phase 5: Swiss Localization (Optional)
**Owner**: Localizer
**Estimated Time**: 40
**Dependencies**: assembly_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Localize whitepaper for Swiss markets:
- Translate to business-level Swiss languages
- Adapt case studies for Swiss context
- Include Swiss regulatory considerations
- Convert all metrics to Swiss standards
- Add Swiss market data and examples
- Ensure formal business tone in each language

### Execution Block (XML)
<phase_execution>
  <phase_id>5</phase_id>
  <instance>localizer</instance>
  <trigger>
    <wait_for>assembly_complete</wait_for>
    <condition>swiss_content</condition>
    <timeout>2400</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/localization/swiss-german-translator.md</module>
    <module>agent_modules/localization/swiss-french-translator.md</module>
    <module>agent_modules/localization/swiss-italian-translator.md</module>
    <module>agent_modules/localization/swiss-language-verifier.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/final/final_whitepaper.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/final/executive_brief.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/localization/</directory>
    <required_files>
      <file type="markdown">whitepaper_de-ch.md</file>
      <file type="markdown">whitepaper_fr-ch.md</file>
      <file type="markdown">whitepaper_it-ch.md</file>
      <file type="json">localization_report.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>localization_complete</create_checkpoint>
    <log_entry>Phase 5 complete: Swiss localization complete</log_entry>
  </completion>
</phase_execution>

## Phase 6: Swiss Compliance (Optional)
**Owner**: Compliance Checker
**Estimated Time**: 20
**Dependencies**: localization_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Ensure Swiss regulatory compliance:
- Verify FINMA compliance for financial content
- Check Swiss data protection requirements
- Validate industry-specific regulations
- Ensure proper disclaimers in all languages
- Verify cultural appropriateness

### Execution Block (XML)
<phase_execution>
  <phase_id>6</phase_id>
  <instance>compliance_checker</instance>
  <trigger>
    <wait_for>localization_complete</wait_for>
    <condition>swiss_content</condition>
    <timeout>1200</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/localization/swiss-compliance-checker.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/localization/whitepaper_de-ch.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/localization/whitepaper_fr-ch.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/localization/whitepaper_it-ch.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/compliance/</directory>
    <required_files>
      <file type="json">compliance_certification.json</file>
      <file type="markdown">required_disclaimers.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>compliance_verified</create_checkpoint>
    <log_entry>Phase 6 complete: Compliance verified</log_entry>
  </completion>
</phase_execution>

## Output Specifications (XML)
<output_specifications>
  <final_outputs>
    <output>
      <name>final_whitepaper</name>
      <path>content/whitepapers/DATE-CONTENT_NAME/whitepaper.md</path>
      <format>markdown</format>
      <requirements>
        <word_count min="5000" max="7000"/>
        <sections min="8" max="12"/>
        <case_studies min="2" max="3"/>
        <citations min="15"/>
        <figures min="5"/>
        <tables min="3"/>
      </requirements>
    </output>
    <output>
      <name>executive_brief</name>
      <path>content/whitepapers/DATE-CONTENT_NAME/executive_brief.md</path>
      <format>markdown</format>
      <requirements>
        <word_count min="300" max="500"/>
      </requirements>
    </output>
    <output>
      <name>slide_deck</name>
      <path>content/whitepapers/DATE-CONTENT_NAME/slides.json</path>
      <format>json</format>
      <requirements>
        <slides min="10" max="15"/>
      </requirements>
    </output>
    <output>
      <name>infographic</name>
      <path>content/whitepapers/DATE-CONTENT_NAME/infographic.json</path>
      <format>json</format>
    </output>
    <output>
      <name>landing_page</name>
      <path>content/whitepapers/DATE-CONTENT_NAME/landing.md</path>
      <format>markdown</format>
    </output>
  </final_outputs>
</output_specifications>

## Quality Gates (Markdown)

### Phase 1: Research Gate
- [ ] Minimum 15 authoritative sources analyzed
- [ ] 3-5 case studies documented
- [ ] Quantitative data gathered and validated
- [ ] Expert insights incorporated
- [ ] Comprehensive outline created
- [ ] Bibliography properly formatted

### Phase 2: Writing Gate
- [ ] Executive summary captures key value
- [ ] Each section logically structured
- [ ] Data properly visualized
- [ ] Case studies include lessons learned
- [ ] Recommendations are actionable
- [ ] Professional tone maintained throughout

### Phase 3: Verification Gate
- [ ] All data points verified
- [ ] Citations properly formatted
- [ ] Logical flow validated
- [ ] Technical accuracy confirmed
- [ ] Consistency across sections
- [ ] Professional language and tone

### Phase 4: Assembly Gate
- [ ] Professional formatting applied
- [ ] All components integrated
- [ ] Visual elements designed
- [ ] Multiple formats prepared
- [ ] Distribution materials ready

### Phase 5: Localization Gate (Swiss Content Only)
- [ ] Professional translations completed
- [ ] Swiss context integrated
- [ ] Business terminology appropriate
- [ ] Cultural nuances addressed
- [ ] Regional formats applied

### Phase 6: Compliance Gate (Swiss Content Only)
- [ ] Regulatory requirements met
- [ ] Industry standards followed
- [ ] Legal disclaimers included
- [ ] Data protection compliant
- [ ] Cultural appropriateness verified

## Error Handlers (XML)
<error_handlers>
  <handler trigger="checkpoint_timeout">
    <action>log_warning</action>
    <action>notify_orchestrator</action>
    <retry attempts="2" delay="600"/>
  </handler>
  <handler trigger="insufficient_research">
    <action>log_error</action>
    <action>request_additional_sources</action>
    <action>extend_research_phase</action>
  </handler>
  <handler trigger="word_count_deviation">
    <action>log_warning</action>
    <action>request_content_adjustment</action>
    <action>continue_with_notation</action>
  </handler>
  <handler trigger="citation_error">
    <action>log_error</action>
    <action>validate_all_citations</action>
    <action>halt_until_resolved</action>
  </handler>
  <handler trigger="quality_gate_failed">
    <action>request_revision</action>
    <action>loop_phase max_attempts="3"/>
  </handler>
</error_handlers>