#!/bin/bash

# Obsidian Second Brain Folder Structure Generator
# For University Library IT Application Developer
# Generated: 2025-01-19

set -e

# Configuration
VAULT_PATH="${1:-.}"
echo "Creating Obsidian vault structure in: $VAULT_PATH"

# Create main folders
folders=(
    "00-Inbox"
    "01-Daily"
    "02-Journal"
    "10-Projects"
    "10-Projects/_project-template"
    "10-Projects/_project-template/architecture"
    "10-Projects/_project-template/deployment"
    "10-Projects/_project-template/troubleshooting"
    "10-Projects/_project-template/security"
    "10-Projects/_project-template/pipelines"
    "20-Code-Snippets"
    "20-Code-Snippets/php"
    "20-Code-Snippets/python"
    "20-Code-Snippets/bash"
    "20-Code-Snippets/yaml"
    "20-Code-Snippets/general"
    "30-AI-Prompts"
    "30-AI-Prompts/skills"
    "30-AI-Prompts/prompts"
    "30-AI-Prompts/agents"
    "30-AI-Prompts/conversations"
    "40-Security"
    "50-Professional-Dev"
    "50-Professional-Dev/certifications"
    "50-Professional-Dev/certifications/az-204"
    "50-Professional-Dev/certifications/az-400"
    "50-Professional-Dev/certifications/azure-ai"
    "50-Professional-Dev/webinars"
    "50-Professional-Dev/courses"
    "60-Conferences"
    "60-Conferences/attended"
    "60-Conferences/presented"
    "70-Resources"
    "80-Templates"
    "90-Archive"
)

for folder in "${folders[@]}"; do
    mkdir -p "$VAULT_PATH/$folder"
    echo "Created: $folder"
done

# Create README files for each main folder
cat > "$VAULT_PATH/00-Inbox/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Inbox

Quick capture location for unsorted notes.

## Purpose
- Meeting notes before filing
- Quick thoughts and ideas
- Tasks to be processed
- Links to review later

## Workflow
Review this folder daily or weekly and move notes to appropriate locations.
EOF

cat > "$VAULT_PATH/01-Daily/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Daily Notes

Auto-generated daily notes via Calendar plugin.

## Contains
- Work logs
- Meeting notes
- Task lists
- Project links

## Configuration
Set Calendar plugin to create notes here using the daily-note template.
EOF

cat > "$VAULT_PATH/02-Journal/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Journal

Long-form work reflections and reviews.

## Contains
- Weekly retrospectives
- Monthly reviews
- Yearly accomplishments
- Career reflections

## Purpose
Separate from daily notes for deeper reflection and performance review preparation.
EOF

cat > "$VAULT_PATH/10-Projects/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Projects

One subfolder per project with consistent internal structure.

## Structure
Each project folder contains:
- `README.md` - Project overview and quick links
- `architecture/` - ADRs and design decisions
- `deployment/` - Azure configs and deployment notes
- `troubleshooting/` - Issue logs with timestamps
- `security/` - Project-specific security notes
- `pipelines/` - CI/CD documentation
- `changelog.md` - Version history
- `contacts.md` - Stakeholders and team
- `todos.md` - Project tasks

## Creating New Projects
Copy `_project-template/` folder and rename.

## Tagging
All notes tagged with `#project/[project-name]` for cross-project queries.
EOF

cat > "$VAULT_PATH/10-Projects/_project-template/README.md" << 'EOF'
---
created: YYYY-MM-DD
project: PROJECT_NAME
tags:
  - project/PROJECT_NAME
  - status/active
---

# PROJECT_NAME

## Overview
Brief description of the project.

## Quick Links
- **Repository**: [GitHub/Azure DevOps URL]
- **Production**: [URL]
- **Staging**: [URL]
- **Azure Portal**: [Resource Group Link]

## Tech Stack
- **Language**: PHP/Python
- **Framework**: 
- **Database**: 
- **Hosting**: Azure Web App for Containers

## Azure Resources
| Resource | Name | Resource Group |
|----------|------|----------------|
| Web App | | |
| ACR | | |
| Key Vault | | |

## Team & Contacts
| Role | Name | Contact |
|------|------|---------|
| | | |

## Status
- **Current Phase**: 
- **Last Deploy**: 
- **Next Milestone**: 

## Related Notes
- [[architecture/]]
- [[deployment/]]
- [[changelog]]
EOF

cat > "$VAULT_PATH/10-Projects/_project-template/changelog.md" << 'EOF'
---
tags:
  - type/changelog
  - project/PROJECT_NAME
---

# Changelog

## [Unreleased]
### Added
### Changed
### Fixed
### Removed

---

## [1.0.0] - YYYY-MM-DD
### Added
- Initial release
EOF

cat > "$VAULT_PATH/10-Projects/_project-template/contacts.md" << 'EOF'
---
tags:
  - type/reference
  - project/PROJECT_NAME
---

# Contacts & Stakeholders

## Team
| Role | Name | Email | Notes |
|------|------|-------|-------|
| | | | |

## Stakeholders
| Name | Department | Interest | Contact |
|------|------------|----------|---------|
| | | | |

## Vendors / External
| Company | Contact | Purpose | Notes |
|---------|---------|---------|-------|
| | | | |
EOF

cat > "$VAULT_PATH/10-Projects/_project-template/todos.md" << 'EOF'
---
tags:
  - type/todo
  - project/PROJECT_NAME
  - status/active
---

# Project Tasks

## In Progress
- [ ] 

## Backlog
- [ ] 

## Completed
- [x] 
EOF

cat > "$VAULT_PATH/20-Code-Snippets/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Code Snippets

Reusable code organized by language and use case.

## Folders
- `php/` - PHP patterns, Symfony, WordPress
- `python/` - Flask patterns, scripts, utilities
- `bash/` - Shell scripts, automation, Azure CLI
- `yaml/` - Docker Compose, Azure DevOps pipelines, GitHub Actions
- `general/` - Cross-language patterns, algorithms

## Tagging
Use `#type/snippet` plus language tag (`#tech/php`, `#tech/python`, etc.)

For project-specific snippets, also add `#project/[name]`
EOF

cat > "$VAULT_PATH/30-AI-Prompts/README.md" << 'EOF'
---
tags:
  - type/reference
---

# AI & Prompt Engineering

AI skills, prompts, and LLM assets.

## Folders
- `skills/` - Custom AI skills and instructions
- `prompts/` - Prompt templates with version history
- `agents/` - Agent configurations (Claude Code, Gemini, Copilot Studio)
- `conversations/` - Notable LLM conversation exports

## Tagging
- `#type/prompt` - Prompt templates
- `#type/skill` - AI skills/instructions
- `#ai/claude`, `#ai/gemini`, `#ai/copilot`, etc.

## Versioning
Include version in frontmatter and maintain version history in each prompt.
EOF

cat > "$VAULT_PATH/40-Security/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Security

Security knowledge base and tracking.

## Contents
- Vulnerability tracking notes
- Audit preparation checklists
- Compliance documentation
- Qualys scan results and remediation
- General security knowledge

## Tagging
- `#security/vulnerability`
- `#security/audit`
- `#security/compliance`
- `#security/qualys`
- `#security/knowledge`

Add `#project/[name]` for project-specific security notes.
EOF

cat > "$VAULT_PATH/50-Professional-Dev/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Professional Development

Learning, certifications, and growth.

## Folders
- `certifications/` - AZ-204, AZ-400, Azure AI study notes
- `webinars/` - Webinar notes and takeaways
- `courses/` - Structured learning materials

## Tagging
- `#type/certification` + `#cert/az-204`, `#cert/az-400`, `#cert/azure-ai`
- `#type/webinar`
- `#type/course`
EOF

cat > "$VAULT_PATH/60-Conferences/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Conferences & Presentations

Events attended and presentations created.

## Folders
- `attended/` - Conference sessions and takeaways
- `presented/` - Presentations authored with linked assets

## Tagging
- `#event/[conference-name]` (e.g., `#event/code4lib`)
- `#type/presentation` for talks given
- Link PDFs and PPTXs directly in notes
EOF

cat > "$VAULT_PATH/70-Resources/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Resources

Reference materials and documentation.

## Contents
- Vendor documentation
- Contact directories
- Tool references
- Bookmarked articles
- Azure documentation excerpts

## Tagging
Use `#type/reference` plus relevant technology tags.
EOF

cat > "$VAULT_PATH/80-Templates/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Templates

Templater template files.

## Available Templates
- `daily-note.md` - Daily note template
- `project-readme.md` - New project README
- `troubleshooting-log.md` - Issue tracking
- `adr.md` - Architecture Decision Record
- `ai-prompt.md` - Prompt template with versioning
- `scan-result.md` - Security scan results
- `journal-entry.md` - Retrospectives and reviews
- `presentation.md` - Conference presentations

## Configuration
Point Templater plugin to this folder.
EOF

cat > "$VAULT_PATH/90-Archive/README.md" << 'EOF'
---
tags:
  - type/reference
---

# Archive

Inactive or completed projects.

## Purpose
Preserve history while reducing active vault clutter.

## Process
1. Update project status tag to `#status/archived`
2. Move entire project folder here
3. Keep folder structure intact for reference
EOF

# Create placeholder snippet READMEs
for lang in php python bash yaml general; do
cat > "$VAULT_PATH/20-Code-Snippets/$lang/README.md" << EOF
---
tags:
  - type/reference
---

# ${lang^} Snippets

Reusable ${lang} code snippets.

## Naming Convention
\`[use-case]-[description].md\`

Example: \`docker-healthcheck.md\`, \`azure-cli-webapp-restart.md\`

## Template
\`\`\`markdown
---
tags:
  - type/snippet
  - tech/$lang
---

# Snippet Title

## Purpose
What this snippet does.

## Code
\\\`\\\`\\\`$lang
# code here
\\\`\\\`\\\`

## Usage
How and when to use this.

## Related
- Links to related snippets
\`\`\`
EOF
done

# Create certification folder READMEs
for cert in az-204 az-400 azure-ai; do
cat > "$VAULT_PATH/50-Professional-Dev/certifications/$cert/README.md" << EOF
---
tags:
  - type/reference
  - cert/$cert
---

# ${cert^^} Certification Study

## Exam Information
- **Exam**: ${cert^^}
- **Status**: Not Started / In Progress / Passed
- **Target Date**: 

## Study Resources
- [ ] Microsoft Learn modules
- [ ] Practice tests
- [ ] Hands-on labs

## Progress
| Topic | Status | Notes |
|-------|--------|-------|
| | | |

## Study Notes
(Link to individual topic notes)
EOF
done

echo ""
echo "=========================================="
echo "Obsidian vault structure created!"
echo "=========================================="
echo ""
echo "Next steps:"
echo "1. Install recommended plugins (see markdown doc)"
echo "2. Copy templates from the markdown doc to 80-Templates/"
echo "3. Configure Calendar plugin to use 01-Daily/"
echo "4. Start migrating existing notes"
echo ""
echo "Folder structure created in: $VAULT_PATH"
