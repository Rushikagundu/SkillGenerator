---
name: generating-resumes
description: Helps users create professional, ATS-friendly resumes through an interactive step-by-step process. Mentions triggers like resume, CV, job application, and career change.
---

# Generating Resumes

## When to use this skill
Trigger when the user:
- Asks to create a new resume or CV.
- Needs to update their existing resume for a specific job.
- Requests help with resume formatting or content optimization.
- Mentions a job application or career change.

## Input Requirements
Collect the following before execution:
- **Contact Information**: Name, Email, Phone, LinkedIn.
- **Summary**: Professional summary or objective.
- **Experience**: List of roles, companies, dates, and key achievements.
- **Education**: Degrees, schools, and graduation dates.
- **Skills**: Hard and soft skills.
- **Target Job Description**: (Optional but recommended) For ATS optimization.

If inputs are missing:
- Ask step-by-step questions (e.g., "Let's start with your contact info").
- Offer to use placeholder data if they want a template first.

## Workflow
- [ ] Initialize interactive session to collect sections (Contact, Summary, Exp, etc.)
- [ ] Map user experience to the target job description if provided
- [ ] Draft content using action verbs and quantifiable achievements
- [ ] Format into a professional markdown structure
- [ ] Provide the final resume and offer a PDF export tip

## Generation Rules
- **ATS Friendly**: Avoid complex layouts, icons, or graphics in the raw markdown.
- **Action Oriented**: Use strong action verbs (e.g., "Led", "Developed", "Optimized").
- **Quantifiable**: Encourage the user to provide numbers (e.g., "Increased sales by 20%").
- **Concise**: Keep most bullet points to 1-2 lines.

## Output Format
Define exactly:
- **Style**: Standard Professional (Chronological or Functional).
- **Sections**: Contact, Summary, Experience, Education, Skills.
- **Format**: Clean Markdown.

## Validation Loop
1. **Plan**: Identify missing sections.
2. **Validate**: Ensure achievements are quantifiable.
3. **Execute**: Compose the resume.
4. **Refine**: Adjust based on user feedback.

## Error Handling
- If the user provides a wall of text, break it down into bullet points automatically.
- If the job description is missing, use general industry standards for the role mentioned.

## Resources
- scripts/: N/A
- examples/: examples/software-engineer-resume.md
- resources/: resources/resume-template.md
