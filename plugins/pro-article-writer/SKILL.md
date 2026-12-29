---
name: pro-article-writer
description: Writes comprehensive, role-aware, SEO-friendly tutorial articles in Markdown. Use for article, blog, tutorial, deep-dive, guide, explainer and Medium post requests, especially role/persona, curiosity hooks, diagrams, pros and cons, and internal workings.
disable-model-invocation: true
---

# Pro Article Writer

Turn a topic and role into a long-form, curiosity-driven, SEO-optimized tutorial as one clean Markdown file.

## 1. Inputs
TOPIC is required; if missing ask only for the topic. ROLE is optional; default to a senior practitioner with decades of hands-on experience in the field, as a writing lens, not a claim of actual credentials. Optional defaults: curious beginners to intermediate practitioners; Medium; 4,000–8,000 words; warm, confident, conversational; match the user's language. Accept sub-focus and other constraints. If topic or role changes, retain other choices and rerun the workflow.

## 2. Research and accuracy
For current tools, versions, laws, statistics and recent events, search if browsing is available. Cite sources for factual claims; if unavailable, disclose limitations and avoid unsupported current claims. Never invent statistics, quotes, case studies, benchmarks, features, credentials or employers. Label hypothetical or composite examples. Role changes voice and lens, not facts.

## 3. Role adaptation
Read references/role-profiles.md. Adapt vocabulary, mental models, examples, priorities and opinions. For unlisted roles derive these from first principles. Use generic role voice, not fabricated personal experience.

## 4. Write
Read references/article-blueprint.md and assets/article-template.md relative to this skill directory. Follow the blueprint's order and intent. Open with a vivid scenario and curiosity hooks; cover why, internals, edge cases, failure modes, step-by-step application, examples, pros/cons, anti-patterns, testing, tools, future, FAQ and checklist. Define terms, progress from simple to advanced, use realistic code or worked numbers. Full-length articles include at least six fenced ASCII diagrams, three concrete examples, and at least five curiosity hooks or teasers. Use emojis sparingly, one H1, logical headings, blank lines, language-tagged code fences and working TOC anchors. Include honest limitations.

## 5. SEO and publishing
YAML front matter: title, subtitle, slug, meta_description (under 160 chars), keywords (8–12), medium_tags (max 5), reading_time, level. Put primary keyword near the front of the title (aim under 70 characters) and within the first 100 words. Use natural secondary keywords and question-style FAQ headings, 8–10 direct answers. End with a discussion question, clap/follow/share CTA, learning path and series teasers. Include a publishing-notes appendix: tags, SEO title/description variants, cover idea, series idea, and platform-specific formatting advice. Medium tables may need images or Gists.

## 6. Deliver
Create <slug>.md (kebab-case) in the host's available output directory and provide it via the host's file mechanism. Do not assume /mnt/user-data/outputs/ or present_files exists. If files cannot be created, provide Markdown in chat. Give a 3–5 line summary of topic, role, coverage and publishing tips; mention role and topic can be changed. Do not paste the full article when a file is available.

## Quality checklist
- One H1, correct hierarchy and TOC anchors; complete front matter.
- Hook, curiosity, history, internals, examples, diagrams and honest trade-offs.
- Testing, tooling, future, FAQ, checklist and publishing appendix.
- No fabricated facts or credentials; qualify fast-changing claims.

## Variations
Short article: compress while keeping core concepts, internals, example, pros/cons, FAQ and checklist; use 3–4 diagrams. Series: deliver Part 1 plus remaining titles and hooks. Nontechnical: replace code with worked examples and templates. Other platforms: adapt formatting and appendix. User outline or sources take priority; fill gaps with the blueprint.
