# content_engine_v2/task_templates/blog_spec.md
**Purpose**: Define template for blog post content creation (2000 words, 5 instances)
**Related**: content_engine_v2/agent_modules/, content_engine_v2/CLAUDE.md
**AI-hints**:
- Template with placeholders for init_content.sh replacement
- Hybrid XML/Markdown format for human readability
- References agent modules for specialized tasks
- Includes optional Swiss localization phases

# Content Task Template: blog
Version: 1.0.0
Type: blog
Instances: 5
Estimated_Time: 45

## Metadata Block (XML)
<template_metadata>
  <type>blog</type>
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
  <estimated_duration>45</estimated_duration>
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
**Word Count**: 1800-2200
**Audience**: Technical professionals and decision makers
**Tone**: Professional yet engaging
**Keywords**: To be researched based on topic
**Deadline**: DATE plus 2 hours
**Target Markets**: US
**Localization Required**: FALSE
**Languages**: EN

### Content Goals
- Primary objective: Educate readers on CONTENT_NAME with actionable insights
- Secondary objectives: Build authority, drive engagement, support SEO
- Success metrics: Read time >3 minutes, shares, backlinks

### Localization Requirements (if applicable)
- Swiss German: FALSE - Zurich/Bern dialect
- Swiss French: FALSE - Romandie variant
- Swiss Italian: FALSE - Ticino dialect
- Compliance check: FALSE - FINMA/Data protection

## Phase 1: Research & Planning
**Owner**: Researcher
**Estimated Time**: 10
**Dependencies**: none

### Instructions (Natural Language)
Research the topic CONTENT_NAME comprehensively:
- Identify 5-7 authoritative sources published within the last 6 months
- Analyze top 3 competitor articles for content gaps
- Research primary and long-tail keywords with search volume data
- Define unique angle and value proposition
- Create audience persona and pain points

### Execution Block (XML)
<phase_execution>
  <phase_id>1</phase_id>
  <instance>researcher</instance>
  <trigger>
    <wait_for>orchestrator_ready</wait_for>
    <timeout>600</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/research/keyword-researcher.md</module>
    <module>agent_modules/research/source-gatherer.md</module>
    <module>agent_modules/research/competitor-analyzer.md</module>
    <module>agent_modules/research/audience-profiler.md</module>
    <module>agent_modules/research/angle-definer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/TASK_SPEC.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/research/</directory>
    <required_files>
      <file type="json">keywords.json</file>
      <file type="markdown">sources.md</file>
      <file type="json">competitor_analysis.json</file>
      <file type="markdown">content_angle.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>research_complete</create_checkpoint>
    <log_entry>Phase 1 complete: Research and planning finished</log_entry>
  </completion>
</phase_execution>

## Phase 2: Content Creation
**Owner**: Writer
**Estimated Time**: 15
**Dependencies**: research_complete

### Instructions (Natural Language)
Write the main blog post content:
- Craft compelling introduction that hooks readers (50-100 words)
- Develop 3-5 main sections (300-500 words each)
- Include relevant examples, data points, and case studies
- Add code snippets or technical examples where applicable
- Write strong conclusion with clear call-to-action
- Maintain consistent tone and voice throughout

### Execution Block (XML)
<phase_execution>
  <phase_id>2</phase_id>
  <instance>writer</instance>
  <trigger>
    <wait_for>research_complete</wait_for>
    <timeout>900</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/planning/outline-builder.md</module>
    <module>agent_modules/writing/intro-writer.md</module>
    <module>agent_modules/writing/body-writer.md</module>
    <module>agent_modules/writing/conclusion-writer.md</module>
    <module>agent_modules/writing/code-example-writer.md</module>
    <module>agent_modules/writing/concept-explainer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/research/keywords.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/sources.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/content_angle.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/writing/</directory>
    <required_files>
      <file type="markdown">draft_article.md</file>
      <file type="json">metadata.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>writing_complete</create_checkpoint>
    <log_entry>Phase 2 complete: Initial draft created</log_entry>
  </completion>
</phase_execution>

## Phase 3: Verification & Enhancement
**Owner**: Verifier
**Estimated Time**: 10
**Dependencies**: writing_complete

### Instructions (Natural Language)
Verify and enhance the content quality:
- Fact-check all claims and statistics against sources
- Check grammar, spelling, and punctuation (target >95% score)
- Assess readability (target Flesch score 60-70)
- Verify SEO keyword integration is natural
- Validate all links and references
- Optimize content flow and transitions
- Suggest improvements for clarity and engagement

### Execution Block (XML)
<phase_execution>
  <phase_id>3</phase_id>
  <instance>verifier</instance>
  <trigger>
    <wait_for>writing_complete</wait_for>
    <timeout>600</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/verification/fact-verifier.md</module>
    <module>agent_modules/verification/grammar-checker.md</module>
    <module>agent_modules/verification/readability-scorer.md</module>
    <module>agent_modules/verification/link-validator.md</module>
    <module>agent_modules/verification/flow-optimizer.md</module>
    <module>agent_modules/verification/improvement-advisor.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/writing/draft_article.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/sources.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/verification/</directory>
    <required_files>
      <file type="markdown">verified_article.md</file>
      <file type="json">quality_report.json</file>
      <file type="markdown">improvements.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>verification_complete</create_checkpoint>
    <log_entry>Phase 3 complete: Content verified and enhanced</log_entry>
  </completion>
</phase_execution>

## Phase 4: Final Assembly
**Owner**: Assembler
**Estimated Time**: 10
**Dependencies**: verification_complete

### Instructions (Natural Language)
Assemble the final deliverable:
- Integrate all improvements and corrections
- Format content for publication (headers, lists, emphasis)
- Add metadata (title, description, tags, featured image specs)
- Generate social media snippets (Twitter, LinkedIn, Facebook)
- Create email newsletter teaser
- Package all assets in final format
- Ensure consistent formatting throughout

### Execution Block (XML)
<phase_execution>
  <phase_id>4</phase_id>
  <instance>assembler</instance>
  <trigger>
    <wait_for>verification_complete</wait_for>
    <timeout>600</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/assembly/content-assembler-agent.md</module>
    <module>agent_modules/distribution/twitter-formatter.md</module>
    <module>agent_modules/distribution/newsletter-curator.md</module>
    <module>agent_modules/distribution/content-atomizer.md</module>
    <module>agent_modules/visual/thumbnail-creator.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/verification/verified_article.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/verification/improvements.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/metadata.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/final/</directory>
    <required_files>
      <file type="markdown">final_article.md</file>
      <file type="json">social_snippets.json</file>
      <file type="markdown">newsletter_teaser.md</file>
      <file type="json">publication_metadata.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>assembly_complete</create_checkpoint>
    <log_entry>Phase 4 complete: Final blog post assembled</log_entry>
  </completion>
</phase_execution>

## Phase 5: Swiss Localization (Optional)
**Owner**: Localizer
**Estimated Time**: 15
**Dependencies**: assembly_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Localize content for Swiss markets:
- Translate to requested Swiss languages (DE-CH, FR-CH, IT-CH)
- Adapt cultural references and examples for Swiss context
- Convert measurements, currencies, dates to Swiss standards
- Ensure proper dialect usage for each region
- Maintain technical accuracy across translations

### Execution Block (XML)
<phase_execution>
  <phase_id>5</phase_id>
  <instance>localizer</instance>
  <trigger>
    <wait_for>assembly_complete</wait_for>
    <condition>swiss_content</condition>
    <timeout>900</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/localization/swiss-german-translator.md</module>
    <module>agent_modules/localization/swiss-french-translator.md</module>
    <module>agent_modules/localization/swiss-italian-translator.md</module>
    <module>agent_modules/localization/swiss-language-verifier.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/final/final_article.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/localization/</directory>
    <required_files>
      <file type="markdown">article_de-ch.md</file>
      <file type="markdown">article_fr-ch.md</file>
      <file type="markdown">article_it-ch.md</file>
      <file type="json">localization_report.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>localization_complete</create_checkpoint>
    <log_entry>Phase 5 complete: Swiss localization finished</log_entry>
  </completion>
</phase_execution>

## Phase 6: Swiss Compliance Check (Optional)
**Owner**: Compliance Checker
**Estimated Time**: 10
**Dependencies**: localization_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Verify Swiss regulatory compliance:
- Check FINMA regulations if financial content
- Verify data protection standards (Swiss DPA)
- Ensure cultural sensitivities are respected
- Validate regional variations are appropriate
- Add necessary legal disclaimers

### Execution Block (XML)
<phase_execution>
  <phase_id>6</phase_id>
  <instance>compliance_checker</instance>
  <trigger>
    <wait_for>localization_complete</wait_for>
    <condition>swiss_content</condition>
    <timeout>600</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/localization/swiss-compliance-checker.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/localization/article_de-ch.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/localization/article_fr-ch.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/localization/article_it-ch.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/compliance/</directory>
    <required_files>
      <file type="json">compliance_report.json</file>
      <file type="markdown">required_disclaimers.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>compliance_verified</create_checkpoint>
    <log_entry>Phase 6 complete: Swiss compliance verified</log_entry>
  </completion>
</phase_execution>

## Output Specifications (XML)
<output_specifications>
  <final_outputs>
    <output>
      <name>final_article</name>
      <path>content/articles/DATE-CONTENT_NAME/final.md</path>
      <format>markdown</format>
      <requirements>
        <word_count min="1800" max="2200"/>
        <sections min="3" max="5"/>
        <images optional="true"/>
        <code_blocks optional="true"/>
      </requirements>
    </output>
    <output>
      <name>social_snippets</name>
      <path>content/articles/DATE-CONTENT_NAME/social.json</path>
      <format>json</format>
    </output>
    <output>
      <name>newsletter_teaser</name>
      <path>content/articles/DATE-CONTENT_NAME/newsletter.md</path>
      <format>markdown</format>
    </output>
    <output>
      <name>metadata</name>
      <path>content/articles/DATE-CONTENT_NAME/metadata.json</path>
      <format>json</format>
    </output>
  </final_outputs>
</output_specifications>

## Quality Gates (Markdown)

### Phase 1: Research Gate
- [ ] Minimum 5 authoritative sources identified
- [ ] Sources less than 6 months old
- [ ] Keywords with search volume data collected
- [ ] Competitor analysis includes 3+ articles
- [ ] Unique angle clearly defined

### Phase 2: Writing Gate
- [ ] Introduction hooks reader (first 50 words)
- [ ] Each section 300-500 words
- [ ] Code examples tested and working (if applicable)
- [ ] Transitions between sections smooth
- [ ] Conclusion includes clear call-to-action

### Phase 3: Verification Gate
- [ ] All facts verified with sources
- [ ] Grammar score > 95%
- [ ] Readability score 60-70
- [ ] SEO keywords naturally integrated
- [ ] All links validated and working

### Phase 4: Assembly Gate
- [ ] Seamless content flow
- [ ] All media/code properly formatted
- [ ] Metadata complete and accurate
- [ ] Social snippets generated for all platforms
- [ ] Newsletter teaser compelling

### Phase 5: Localization Gate (Swiss Content Only)
- [ ] All required languages translated
- [ ] Cultural references appropriate
- [ ] Regional dialects correct
- [ ] Technical terms properly localized
- [ ] Format standards applied (dates, numbers, currency)

### Phase 6: Compliance Gate (Swiss Content Only)
- [ ] FINMA regulations met (if financial)
- [ ] Data protection standards followed
- [ ] Cultural sensitivities addressed
- [ ] Regional variations respected
- [ ] Legal disclaimers included where needed

## Error Handlers (XML)
<error_handlers>
  <handler trigger="checkpoint_timeout">
    <action>log_warning</action>
    <action>notify_orchestrator</action>
    <retry attempts="1" delay="300"/>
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
  <handler trigger="word_count_violation">
    <action>log_warning</action>
    <action>request_edit</action>
    <action>continue_with_warning</action>
  </handler>
</error_handlers>