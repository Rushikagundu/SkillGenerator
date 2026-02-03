---
name: generating-twitter-posts
description: Generates creative, high-engagement Twitter (X) posts based on user topics. Supports hooks, threads, and viral-style formatting.
---

# Generating Twitter Posts

## When to use this skill
Trigger when the user:
- Requests help writing a tweet or an X post.
- Asks for a Twitter thread on a specific topic.
- Wants to announce something in a concise and viral-friendly way.
- Needs to share an opinion, insight, or "hot take" for social media.

## Input Requirements
Collect the following before execution:
- **Topic/Idea**: The core message or link to discuss.
- **Style**: (e.g., Punchy, Contradictory, Educational, Humorous, or Thread).
- **Goal**: (e.g., Get likes, Drive traffic, Start a discussion).
- **Emoji Presence**: (Allowed/Minimal/None).

If inputs are missing:
- Ask the user for the specific angle or style they prefer.
- Do not assume the tweet length or thread structure.

## Workflow
- [ ] Collect the topic and style preferences.
- [ ] Draft 3 distinct variations of the tweet (different hooks).
- [ ] For threads, plan the 3-5 tweet sequence with a strong opener.
- [ ] Validate character counts (under 280 chars per tweet).
- [ ] Provide the draft and offer to refine or add hashtags/media suggestions.

## Generation Rules
- **Conciseness**: Max 280 characters per tweet.
- **Hook-Driven**: The first line must be a "stop-the-scroll" statement.
- **Viral Formatting**: Use line breaks for readability and focus on one idea per tweet.
- **Threads**: Ensure the first tweet promises value to keep users scrolling.

## Output Format
- **Variation 1**: Short & Punchy.
- **Variation 2**: Contradictory/Engagement Bait.
- **Variation 3**: Value-Lead/Educational.
- **Threads**: Clearly numbered (1/n).

## Validation Loop
1. **Plan**: Select the hook type and content angle.
2. **Validate**: Check character limits and engagement potential.
3. **Execute**: Draft the variations or thread.
4. **Refine**: Apply user feedback to specific lines.

## Error Handling
- If the topic is too complex for one tweet, offer a thread version.
- If the user provides an overly long text, summarize it for the tweet.

## Resources
- scripts/: N/A
- examples/: `examples/viral-thread.md`, `examples/punchy-tweet.md`
- resources/: N/A
