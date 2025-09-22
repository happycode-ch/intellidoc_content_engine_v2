# content_engine_v2/task_templates/social_spec.md
**Purpose**: Define template for multi-platform social media content (3 instances minimum)
**Related**: content_engine_v2/agent_modules/, content_engine_v2/CLAUDE.md
**AI-hints**:
- Template for rapid social media content creation
- Multi-platform optimization (Twitter, LinkedIn, Instagram, Facebook)
- Minimal instances for speed

# Content Task Template: social
Version: 1.0.0
Type: social
Instances: 3
Estimated_Time: 15

## Metadata Block (XML)
<template_metadata>
  <type>social</type>
  <version>1.0.0</version>
  <instances_required>
    <instance role="orchestrator" mandatory="true"/>
    <instance role="writer" mandatory="true"/>
    <instance role="assembler" mandatory="true"/>
    <instance role="localizer" mandatory="false" condition="swiss_content"/>
  </instances_required>
  <estimated_duration>15</estimated_duration>
  <checkpoint_chain>
    <checkpoint name="orchestrator_ready" triggers="writer"/>
    <checkpoint name="writing_complete" triggers="assembler"/>
    <checkpoint name="assembly_complete" triggers="localizer|delivery"/>
    <checkpoint name="localization_complete" triggers="delivery"/>
  </checkpoint_chain>
</template_metadata>

## Global Requirements (Markdown)
**Topic**: CONTENT_NAME
**Content Type**: Multi-platform social posts
**Audience**: Platform-specific (professional on LinkedIn, casual on Twitter, visual on Instagram)
**Tone**: Engaging, conversational, platform-appropriate
**Keywords**: Trending hashtags and relevant keywords
**Deadline**: DATE plus 30 minutes
**Target Markets**: US
**Localization Required**: FALSE
**Languages**: EN

### Content Goals
- Primary objective: Drive engagement on CONTENT_NAME across social platforms
- Secondary objectives: Increase reach, generate discussion, drive traffic
- Success metrics: Engagement rate, shares, clicks, comments

### Platform Requirements
- **Twitter/X**: 280 characters, thread option, hashtags
- **LinkedIn**: Professional tone, 1300 characters, rich media
- **Instagram**: Caption with emojis, hashtags, visual focus
- **Facebook**: Conversational, shareable, community-focused

### Localization Requirements (if applicable)
- Swiss German: FALSE - Casual social dialect
- Swiss French: FALSE - Informal Romandie style
- Swiss Italian: FALSE - Social Ticino variant
- Compliance check: FALSE - Platform guidelines

## Phase 1: Content Creation
**Owner**: Writer
**Estimated Time**: 8
**Dependencies**: none

### Instructions (Natural Language)
Create platform-optimized social content:
- Research trending hashtags for CONTENT_NAME
- Write Twitter/X post (280 chars) with thread option
- Create LinkedIn post with professional insights
- Draft Instagram caption with relevant emojis
- Write Facebook post for community engagement
- Identify key message for all platforms
- Create consistent call-to-action across platforms
- Suggest visual elements for each platform

### Execution Block (XML)
<phase_execution>
  <phase_id>1</phase_id>
  <instance>writer</instance>
  <trigger>
    <wait_for>orchestrator_ready</wait_for>
    <timeout>480</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/distribution/twitter-formatter.md</module>
    <module>agent_modules/distribution/instagram-packager.md</module>
    <module>agent_modules/distribution/content-atomizer.md</module>
    <module>agent_modules/research/keyword-researcher.md</module>
    <module>agent_modules/writing/intro-writer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/TASK_SPEC.md</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/writing/</directory>
    <required_files>
      <file type="json">twitter_content.json</file>
      <file type="json">linkedin_content.json</file>
      <file type="json">instagram_content.json</file>
      <file type="json">facebook_content.json</file>
      <file type="json">hashtag_research.json</file>
      <file type="json">visual_suggestions.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>writing_complete</create_checkpoint>
    <log_entry>Phase 1 complete: Social content created</log_entry>
  </completion>
</phase_execution>

## Phase 2: Assembly & Optimization
**Owner**: Assembler
**Estimated Time**: 7
**Dependencies**: writing_complete

### Instructions (Natural Language)
Assemble and optimize social media package:
- Ensure message consistency across platforms
- Optimize hashtags for each platform
- Create posting schedule recommendations
- Generate UTM parameters for tracking
- Create visual content specifications
- Package content for social media tools
- Add platform-specific best practices notes
- Create A/B testing variations

### Execution Block (XML)
<phase_execution>
  <phase_id>2</phase_id>
  <instance>assembler</instance>
  <trigger>
    <wait_for>writing_complete</wait_for>
    <timeout>420</timeout>
  </trigger>
  <load_modules>
    <module>agent_modules/assembly/content-assembler-agent.md</module>
    <module>agent_modules/visual/thumbnail-creator.md</module>
    <module>agent_modules/visual/ai-prompt-engineer.md</module>
  </load_modules>
  <inputs>
    <file>.content_ops/CONTENT_NAME/outputs/writing/twitter_content.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/linkedin_content.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/instagram_content.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/facebook_content.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/hashtag_research.json</file>
    <file>.content_ops/CONTENT_NAME/outputs/writing/visual_suggestions.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/final/</directory>
    <required_files>
      <file type="json">social_media_package.json</file>
      <file type="markdown">posting_schedule.md</file>
      <file type="json">utm_parameters.json</file>
      <file type="json">visual_specs.json</file>
      <file type="json">ab_test_variations.json</file>
      <file type="markdown">best_practices.md</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>assembly_complete</create_checkpoint>
    <log_entry>Phase 2 complete: Social package assembled</log_entry>
  </completion>
</phase_execution>

## Phase 3: Swiss Localization (Optional)
**Owner**: Localizer
**Estimated Time**: 10
**Dependencies**: assembly_complete
**Condition**: swiss_content=true

### Instructions (Natural Language)
Localize social content for Swiss markets:
- Adapt content for Swiss German, French, Italian audiences
- Use appropriate informal dialects for social media
- Include Swiss-specific hashtags and trends
- Adapt cultural references and humor
- Ensure platform compliance in Switzerland

### Execution Block (XML)
<phase_execution>
  <phase_id>3</phase_id>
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
    <file>.content_ops/CONTENT_NAME/outputs/final/social_media_package.json</file>
  </inputs>
  <outputs>
    <directory>.content_ops/CONTENT_NAME/outputs/localization/</directory>
    <required_files>
      <file type="json">social_de-ch.json</file>
      <file type="json">social_fr-ch.json</file>
      <file type="json">social_it-ch.json</file>
      <file type="json">swiss_hashtags.json</file>
    </required_files>
  </outputs>
  <completion>
    <create_checkpoint>localization_complete</create_checkpoint>
    <log_entry>Phase 3 complete: Swiss localization done</log_entry>
  </completion>
</phase_execution>

## Output Specifications (XML)
<output_specifications>
  <final_outputs>
    <output>
      <name>social_package</name>
      <path>content/social/DATE-CONTENT_NAME/package.json</path>
      <format>json</format>
      <requirements>
        <platforms min="4">Twitter, LinkedIn, Instagram, Facebook</platforms>
        <variations min="2" per_platform="true"/>
      </requirements>
    </output>
    <output>
      <name>twitter_posts</name>
      <path>content/social/DATE-CONTENT_NAME/twitter.json</path>
      <format>json</format>
      <requirements>
        <character_limit max="280"/>
        <thread_posts max="5"/>
        <hashtags min="2" max="5"/>
      </requirements>
    </output>
    <output>
      <name>linkedin_post</name>
      <path>content/social/DATE-CONTENT_NAME/linkedin.json</path>
      <format>json</format>
      <requirements>
        <character_limit max="1300"/>
        <hashtags min="3" max="10"/>
      </requirements>
    </output>
    <output>
      <name>instagram_post</name>
      <path>content/social/DATE-CONTENT_NAME/instagram.json</path>
      <format>json</format>
      <requirements>
        <character_limit max="2200"/>
        <hashtags min="5" max="30"/>
        <emojis min="3"/>
      </requirements>
    </output>
    <output>
      <name>facebook_post</name>
      <path>content/social/DATE-CONTENT_NAME/facebook.json</path>
      <format>json</format>
      <requirements>
        <character_limit max="500" recommended="true"/>
      </requirements>
    </output>
    <output>
      <name>visual_specs</name>
      <path>content/social/DATE-CONTENT_NAME/visuals.json</path>
      <format>json</format>
    </output>
  </final_outputs>
</output_specifications>

## Quality Gates (Markdown)

### Phase 1: Writing Gate
- [ ] Platform-specific content created
- [ ] Character limits respected
- [ ] Hashtags researched and relevant
- [ ] Call-to-action clear
- [ ] Visual elements suggested
- [ ] Tone appropriate for each platform

### Phase 2: Assembly Gate
- [ ] Consistent messaging across platforms
- [ ] UTM tracking parameters added
- [ ] Posting schedule optimized
- [ ] Visual specifications complete
- [ ] A/B variations created
- [ ] Best practices documented

### Phase 3: Localization Gate (Swiss Content Only)
- [ ] All languages translated appropriately
- [ ] Cultural adaptations made
- [ ] Swiss hashtags included
- [ ] Informal tone maintained
- [ ] Regional preferences respected

## Error Handlers (XML)
<error_handlers>
  <handler trigger="checkpoint_timeout">
    <action>log_warning</action>
    <action>use_default_content</action>
    <action>continue</action>
  </handler>
  <handler trigger="character_limit_exceeded">
    <action>auto_truncate</action>
    <action>preserve_call_to_action</action>
    <action>log_modification</action>
  </handler>
  <handler trigger="missing_hashtags">
    <action>use_trending_defaults</action>
    <action>log_warning</action>
  </handler>
  <handler trigger="quality_gate_failed">
    <action>quick_revision</action>
    <action>continue_with_best_effort</action>
  </handler>
</error_handlers>