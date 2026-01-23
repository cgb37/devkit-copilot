# Skills Setup Guide

This guide explains how to set up and run the `setup-skills.sh` script to link devkit-copilot skills to your Obsidian vault.

## Overview

The `setup-skills.sh` script creates symbolic links from the devkit-copilot skills directory to your Obsidian vault's `60-AIKnowledge/Skills` folder, allowing your AI assistant to access and use these skills.

## Prerequisites

Before running the setup script, ensure you have:

1. **Both repositories cloned:**
   - `devkit-copilot` repository
   - `UML-Developer-Vault` repository (or your target Obsidian vault)

2. **File system permissions:**
   - Write access to both directories
   - Ability to create symbolic links (standard on macOS/Linux)

## Setup Steps

### 1. Configure Environment Variables

The script uses a `.env` file at the repository root to locate both repositories.

**Option A: Use the provided template**

```bash
# From the devkit-copilot repository root
cp .env.example .env
```

Then edit `.env` to match your local paths:

```bash
# .env file contents
DEVKIT_COPILOT_PATH=/Users/yourname/Code/CGB/devkit-copilot
UML_VAULT_PATH=/Users/yourname/Code/UML/UML-Developer-Vault
```

**Option B: Use environment variables**

If you prefer not to use a `.env` file, you can export environment variables in your shell:

```bash
export DEVKIT_COPILOT_PATH="$HOME/Code/CGB/devkit-copilot"
export UML_VAULT_PATH="$HOME/Code/UML/UML-Developer-Vault"
```

**Option C: Use defaults**

If neither a `.env` file nor environment variables are set, the script uses these defaults:
- `DEVKIT_COPILOT_PATH`: `$HOME/Code/CGB/devkit-copilot`
- `UML_VAULT_PATH`: `$HOME/Code/UML/UML-Developer-Vault`

### 2. Run the Setup Script

From the devkit-copilot repository root:

```bash
bash scripts/setup-skills.sh
```

### 3. Verify Installation

After the script completes successfully, verify the links were created:

```bash
ls -la "$UML_VAULT_PATH/60-AIKnowledge/Skills"
```

You should see symbolic links pointing to your devkit-copilot skills directory.

## What the Script Does

1. **Loads environment configuration:**
   - Checks for `.env` at repository root
   - Falls back to environment variables or defaults

2. **Validates paths:**
   - Verifies both repositories exist
   - Exits with an error if paths are invalid

3. **Creates directory structure:**
   - Creates `60-AIKnowledge/Skills` in the vault if needed

4. **Links skills:**
   - Creates symbolic links for each skill
   - Removes existing links before creating new ones
   - Warns if skill directories don't exist

5. **Generates `.env.example`:**
   - Creates template file if it doesn't exist

## Adding New Skills

To add additional skills to the linking process:

1. Edit `scripts/setup-skills.sh`
2. Find the `SKILLS` array:
   ```bash
   SKILLS=(
       "obsidian-note-generator"
       # Add more skills here as needed
   )
   ```
3. Add your new skill name to the array
4. Re-run the script

## Troubleshooting

### Error: Repository path does not exist

**Solution:** Update your `.env` file with the correct paths to your repositories.

```bash
# Edit .env and set the correct paths
code .env  # or use your preferred editor
```

### Warning: Skill not found

**Cause:** The skill directory doesn't exist in `devkit-copilot/skills/`

**Solution:** Ensure the skill name in the `SKILLS` array matches the actual directory name.

### Warning: Target is a directory

**Cause:** A regular directory (not a symlink) already exists at the target location.

**Solution:** Back up and manually remove the directory if safe:

```bash
mv "$UML_VAULT_PATH/60-AIKnowledge/Skills/skill-name" \
   "$UML_VAULT_PATH/60-AIKnowledge/Skills/skill-name.backup"
```

Then re-run the setup script.

### Permission Denied

**Cause:** Insufficient permissions to create symbolic links or directories.

**Solution:** Check directory permissions or run with appropriate privileges.

## New Machine Setup

When setting up on a new machine:

1. Clone both repositories
2. Navigate to devkit-copilot
3. Copy and edit `.env`:
   ```bash
   cp .env.example .env
   # Edit .env with your local paths
   ```
4. Run the setup script:
   ```bash
   bash scripts/setup-skills.sh
   ```

## Related Files

- **Script:** [scripts/setup-skills.sh](../scripts/setup-skills.sh)
- **Environment template:** [.env.example](../.env.example)
- **Skills directory:** [skills/](../skills/)

## Support

For issues or questions:
- Check the [main README](../README.md)
- Review script output for specific error messages
- Verify both repositories are properly cloned
