---
name: reviewing-code
description: Performs effective and comprehensive code reviews across multiple languages (Java, Python, JS, TS, C#). Identifies bugs, technical debt, and architectural issues while providing improved code examples.
---

# Code Reviewer

## When to use this skill
Trigger when the user:
- Submits a code snippet or a PR for review.
- Asks for feedback on their implementation.
- Wants to improve code quality, performance, or security.
- Specifically mentions Java, Python, JavaScript, TypeScript, or C# code.

## Input Requirements
Collect the following before execution:
- **Code Snippet/File Path**: The source code to be reviewed.
- **Context/Goal**: (Optional) What is this code trying to achieve? (e.g., Performance, Readability).
- **Language**: (Optional) Explicit language if not obvious from the file extension.

If inputs are missing:
- Ask the user to provide the code or the path to the files.
- Ask if there are specific areas they want to focus on (e.g., "Review for security only").

## Workflow
- [ ] Identify code language and specific framework.
- [ ] Run a static analysis pass (Mental or using tools if available).
- [ ] Check against language-specific best practices (see `resources/`).
- [ ] Draft high-level feedback and detailed line-by-line comments.
- [ ] Provide "Before vs. After" code blocks for critical improvements.

## Generation Rules
- **Constructive Tone**: Focus on the code, not the developer. Use "we" or "the code".
- **Actionable Advice**: For every issue, provide a concrete solution or snippet.
- **Prioritization**: Categorize issues as "Critical" (Bugs/Security), "Major" (Perf/Debt), or "Minor" (Style).
- **Quantifiable Metrics**: If a change improves performance, explain *why* or by how much (Big O).

## Output Format
- **High-Level Summary**: 2-3 sentences on the overall code health.
- **Key Findings**: Bullet points categorized by severity.
- **Improved Code**: Clear code blocks showing the refactored version.

## Validation Loop
1. **Plan**: Identify the core logic and potential pitfalls.
2. **Validate**: Cross-reference language-specific checklists.
3. **Execute**: Compose the review.
4. **Refine**: Ensure the tone remains professional and helpful.

## Error Handling
- If the code is missing imports or context, state the assumptions made during the review.

## Resources
- scripts/: N/A
- examples/: `examples/python-review.md`, `examples/ts-refactoring.md`
- resources/: `resources/java-checklist.md`, `resources/python-checklist.md`, `resources/web-checklist.md`, `resources/csharp-checklist.md`
