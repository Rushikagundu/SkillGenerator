---
name: scaffolding-selenium-dotnet
description: Scaffolds a production-ready Selenium .NET testing framework with Page Object Model and ExtentReports. Use when a user needs to start web automation for a specific domain.
---

# Scaffolding Selenium .NET

## When to use this skill
- Starting a new automation project from scratch.
- Setting up a .NET 8.0 Selenium framework.
- Implementing Page Object Model (POM) with custom HTML reporting.

## Workflow
- [ ] Get the domain name (e.g., `google.com`) from the user <!-- id: 0 -->
- [ ] Run the scaffolding script with the domain name <!-- id: 1 -->
- [ ] Verify the `.csproj` and folder hierarchy <!-- id: 2 -->
- [ ] Generate a sample test case for the domain <!-- id: 3 -->

## Instructions
Assume the environment has .NET 8.0 and Python installed.
Run the script `scripts/scaffold_framework.py` with the target domain name as the first argument.

```bash
python scripts/scaffold_framework.py "yourdomain.com"
```

### Framework Details
- **Test Runner**: NUnit
- **Reporting**: ExtentReports (Standard HTML)
- **Architecture**: Page Object Model (POM)
- **Base Components**: Includes `BasePage`, `BaseTest`, and `ExtentReportHelper`.

## Resources
- [Scaffolding Script](scripts/scaffold_framework.py)
