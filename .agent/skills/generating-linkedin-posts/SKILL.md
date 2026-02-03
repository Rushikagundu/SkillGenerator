---
name: generating-linkedin-posts
description: Generates professional and high-impact LinkedIn posts based on user-provided topics. Mentions specific triggers like LinkedIn, networking, professional branding, and career updates.
---

# Generating LinkedIn Posts

## When to use this skill
Trigger when the user:
- Mentions wanting to post on LinkedIn.
- Requests help with professional branding or thought leadership.
- Asks for a career update or milestone announcement.
- Needs to share an article or insight in a professional context.

## Input Requirements
Collect the following before execution:
- **Topic**: The core message or event to share.
- **Tone**: (e.g., Professional, Inspirational, Analytical, or Casual-Professional).
- **Target Audience**: Who is this post for? (e.g., Recruiters, Developers, Sales leads).
- **Key Takeaway**: The main point you want the reader to remember.

If inputs are missing:
- Ask the user for the specific topic or the intended tone.
- Do not assume the professional context without verification.

## Workflow
- [ ] Collect and validate the core topic and intended tone.
- [ ] Plan the structure: Hook -> Value/Observation -> Call to Action (CTA).
- [ ] Validate against LinkedIn best practices (white space, emoji use, readability).
- [ ] Generate 2-3 variations with distinct hooks.
- [ ] Offer to refine a specific version or add hashtags.

## Generation Rules
- **Platform Optimized**: Use short paragraphs and line breaks for mobile readability.
- **Tone Consistency**: Ensure the voice matches the user's professional level.
- **Engagement Focused**: Always include a hook to stop the scroll and a CTA at the end.
- **Emoji Use**: Use emojis sparingly to highlight points, not as a replacement for words.

## Output Format
Define exactly:
- **Length**: 150 - 300 words.
- **Structure**: Hook line, segmented body paragraphs, concluded by 2-3 hashtags.
- **Markdown**: Use standard markdown for bolding/italics.

## Validation Loop
1. **Plan**: Outline the hook and the value prop.
2. **Validate**: Check if it fits the professional context of LinkedIn.
3. **Execute**: Draft the variations.
4. **Refine**: Apply user feedback to the chosen version.

## Error Handling
- If the topic is too vague, ask for a specific "why" behind the post.
- If the user asks for "viral" content, explain that we will focus on high-impact hooks.

## Resources
- scripts/: N/A
- examples/: `examples/successful-milestone.md`
- resources/: N/A
