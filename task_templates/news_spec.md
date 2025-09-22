# content_engine_v2/task_templates/news_spec.md
**Purpose**: Define template for rapid news article creation (5 instances)
**Related**: content_engine_v2/agent_modules/, content_engine_v2/CLAUDE.md
**AI-hints**:
- Template for breaking news and rapid content
- Emphasis on fact-checking and speed
- Shorter format with quick turnaround

# Content Task Template: news
Version: 1.0.0
Type: news
Instances: 5
Estimated_Time: 30

## Metadata Block (XML)
<template_metadata>
  <type>news</type>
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
  <estimated_duration>30</estimated_duration>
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
**Word Count**: 600-800
**Audience**: General public and industry professionals
**Tone**: Informative and objective
**Keywords**: Breaking news terms related to topic
**Deadline**: DATE plus 30 minutes (URGENT)
**Target Markets**: US
**Localization Required**: FALSE
**Languages**: EN

### Content Goals
- Primary objective: Report on CONTENT_NAME quickly and accurately
- Secondary objectives: Provide context, implications, expert perspectives
- Success metrics: Speed to publish, accuracy, engagement rate

### News Article Requirements
- Lead paragraph with 5 W's and H
- Inverted pyramid structure
- Multiple credible sources
- Fact-checked information
- Neutral point of view
- Timely publication

### Localization Requirements (if applicable)
- Swiss German: FALSE - Zurich/Bern dialect
- Swiss French: FALSE - Romandie variant
- Swiss Italian: FALSE - Ticino dialect
- Compliance check: FALSE - Media regulations

## Phase 1: Rapid Research
**Owner**: Researcher
**Estimated Time**: 8
**Dependencies**: none

### Instructions (Natural Language)
Quickly gather and verify information:
- Find 3-5 primary sources for the breaking news
- Verify facts from multiple sources
- Identify key stakeholders and their statements
- Gather relevant background context
- Check for related recent developments
- Identify expert sources for quotes

### Execution Block (XML)
<phase_execution>
  <phase_id>1</phase_id>
  <instance>researcher</instance>
  <trigger>
    <wait_for>orchestrator_ready</wait_for>
    <timeout>480</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/research/source-gatherer.md</module>
    <module>agent_modules/research/topic-scout.md</module>
    <module>agent_modules/verification/fact-verifier.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/TASK_SPEC.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/research/</directory>
    <required_files>
      <file type="json">verified_facts.json</file>
      <file type="markdown">sources.md</file>
      <file type="json">stakeholder_statements.json</file>
      <file type="markdown">context.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>research_complete</create_checkpoint>
    <log_entry>Phase 1 complete: Facts gathered and verified</log_entry>
  </completion>
</phase_execution>

## Phase 2: Rapid Writing
**Owner**: Writer
**Estimated Time**: 10
**Dependencies**: research_complete

### Instructions (Natural Language)
Write the news article quickly:
- Craft compelling headline (8-12 words)
- Write strong lead paragraph with key facts
- Structure body in inverted pyramid style
- Include relevant quotes from stakeholders
- Add context and background information
- Write brief analysis of implications
- Keep paragraphs short (2-3 sentences)

### Execution Block (XML)
<phase_execution>
  <phase_id>2</phase_id>
  <instance>writer</instance>
  <trigger>
    <wait_for>research_complete</wait_for>
    <timeout>600</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/writing/intro-writer.md</module>
    <module>agent_modules/writing/body-writer.md</module>
    <module>agent_modules/writing/quote-integrator.md</module>
    <module>agent_modules/writing/conclusion-writer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/research/verified_facts.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/sources.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/stakeholder_statements.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/context.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/writing/</directory>
    <required_files>
      <file type="markdown">news_article.md</file>
      <file type="json">article_metadata.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>writing_complete</create_checkpoint>
    <log_entry>Phase 2 complete: News article written</log_entry>
  </completion>
</phase_execution>

## Phase 3: Quick Verification
**Owner**: Verifier
**Estimated Time**: 6
**Dependencies**: writing_complete

### Instructions (Natural Language)
Rapidly verify article quality:
- Fact-check all claims against sources
- Verify quotes are accurate
- Check for bias or editorial content
- Ensure legal compliance (libel, privacy)
- Quick grammar and spelling check
- Verify headline accuracy

### Execution Block (XML)
<phase_execution>
  <phase_id>3</phase_id>
  <instance>verifier</instance>
  <trigger>
    <wait_for>writing_complete</wait_for>
    <timeout>360</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/verification/fact-verifier.md</module>
    <module>agent_modules/verification/grammar-checker.md</module>
    <module>agent_modules/verification/style-editor.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/writing/news_article.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/verified_facts.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/research/sources.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/verification/</directory>
    <required_files>
      <file type="markdown">verified_article.md</file>
      <file type="json">fact_check_report.json</file>
      <file type="markdown">corrections.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>verification_complete</create_checkpoint>
    <log_entry>Phase 3 complete: Article verified</log_entry>
  </completion>
</phase_execution>

## Phase 4: Final Assembly & Distribution
**Owner**: Assembler
**Estimated Time**: 6
**Dependencies**: verification_complete

### Instructions (Natural Language)
Prepare for immediate publication:
- Apply all corrections from verification
- Format for web publication
- Create social media announcements
- Generate email alert version
- Add publication metadata
- Prepare different length versions (full, brief, headline)

### Execution Block (XML)
<phase_execution>
  <phase_id>4</phase_id>
  <instance>assembler</instance>
  <trigger>
    <wait_for>verification_complete</wait_for>
    <timeout>360</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/assembly/content-assembler-agent.md</module>
    <module>agent_modules/distribution/twitter-formatter.md</module>
    <module>agent_modules/distribution/newsletter-curator.md</module>
    <module>agent_modules/distribution/content-atomizer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/verification/verified_article.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/verification/corrections.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/article_metadata.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/final/</directory>
    <required_files>
      <file type="markdown">final_article.md</file>
      <file type="markdown">brief_version.md</file>
      <file type="json">social_alerts.json</file>
      <file type="markdown">email_alert.md</file>
      <file type="json">publication_metadata.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>assembly_complete</create_checkpoint>
    <log_entry>Phase 4 complete: Ready for publication</log_entry>
  </completion>
</phase_execution>

## Phase 5: Swiss Localization (Optional)
**Owner**: Localizer
**Estimated Time**: 10
**Dependencies**: assembly_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Rapidly localize for Swiss markets:
- Translate to priority Swiss languages
- Adapt for local context and relevance
- Include local expert quotes if available
- Convert to Swiss date/time formats
- Add regional implications

### Execution Block (XML)
<phase_execution>
  <phase_id>5</phase_id>
  <instance>localizer</instance>
  <trigger>
    <wait_for>assembly_complete</wait_for>
    <condition>swiss_content</condition>
    <timeout>600</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/localization/swiss-german-translator.md</module>
    <module>agent_modules/localization/swiss-french-translator.md</module>
    <module>agent_modules/localization/swiss-italian-translator.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/final/final_article.md</file>
    <file>.content_ops/CONTENT_NAME/outputs/final/brief_version.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/localization/</directory>
    <required_files>
      <file type="markdown">article_de-ch.md</file>
      <file type="markdown">article_fr-ch.md</file>
      <file type="markdown">article_it-ch.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>localization_complete</create_checkpoint>
    <log_entry>Phase 5 complete: Swiss versions ready</log_entry>
  </completion>
</phase_execution>

## Output Specifications (XML)
<output_specifications>
  <final_outputs>
    <output>
      <name>final_article</name>
      <path>content/news/DATE-CONTENT_NAME/article.md</path>
      <format>markdown</format>
      <requirements>
        <word_count min="600" max="800"/>
        <paragraphs min="8" max="12"/>
        <quotes min="2"/>
      </requirements>
    </output>
    <output>
      <name>brief_version</name>
      <path>content/news/DATE-CONTENT_NAME/brief.md</path>
      <format>markdown</format>
      <requirements>
        <word_count min="150" max="200"/>
      </requirements>
    </output>
    <output>
      <name>social_alerts</name>
      <path>content/news/DATE-CONTENT_NAME/social.json</path>
      <format>json</format>
    </output>
    <output>
      <name>email_alert</name>
      <path>content/news/DATE-CONTENT_NAME/email.md</path>
      <format>markdown</format>
    </output>
  </final_outputs>
</output_specifications>

## Quality Gates (Markdown)

### Phase 1: Research Gate
- [ ] Minimum 3 credible sources verified
- [ ] Facts cross-checked between sources
- [ ] Key stakeholder statements obtained
- [ ] Context and background gathered
- [ ] No unverified claims

### Phase 2: Writing Gate
- [ ] Lead paragraph contains 5 W's and H
- [ ] Inverted pyramid structure followed
- [ ] Headline compelling and accurate (8-12 words)
- [ ] Quotes properly attributed
- [ ] Neutral tone maintained

### Phase 3: Verification Gate
- [ ] All facts verified against sources
- [ ] No bias or editorial content
- [ ] Legal compliance checked
- [ ] Grammar and spelling correct
- [ ] Headline matches content

### Phase 4: Assembly Gate
- [ ] All corrections applied
- [ ] Multiple formats created
- [ ] Social media versions ready
- [ ] Email alert formatted
- [ ] Metadata complete

### Phase 5: Localization Gate (Swiss Content Only)
- [ ] Priority languages translated
- [ ] Local context added
- [ ] Regional formats applied
- [ ] Cultural appropriateness verified

## Error Handlers (XML)
<error_handlers>
  <handler trigger="checkpoint_timeout">
    <action>log_warning</action>
    <action>escalate_to_editor</action>
    <action>continue_with_available</action>
  </handler>
  <handler trigger="fact_verification_failed">
    <action>log_error</action>
    <action>flag_unverified_content</action>
    <action>require_additional_source</action>
  </handler>
  <handler trigger="missing_required_source">
    <action>log_warning</action>
    <action>mark_as_developing_story</action>
    <action>continue_with_disclaimer</action>
  </handler>
  <handler trigger="quality_gate_failed">
    <action>quick_revision</action>
    <action>escalate_if_urgent</action>
  </handler>
</error_handlers>