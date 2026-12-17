# kaywoz/.github

Shared defaults for kaywoz's repos.

| Path | What it does |
|---|---|
| `claude/writing-style.md` | Writing rules for Claude (chat replies, PR / issue / commit text). Source of truth. |
| `claude/skills/<name>/` | Shared Claude skills, copied whole into each target's `.claude/skills/<name>/`. Source of truth. |
| `claude/sync-targets.txt` | Repos and files that get the shared blocks. |
| `.github/workflows/sync-claude-shared.yml` | On change, opens a PR in each target repo with the updated block. |
| `SECURITY.md` | Default security policy for repos that don't have their own (needs this repo to be public). |

## Using a shared block in a repo

Put the markers in the repo's `CLAUDE.md` where the block belongs; the block name is the file
name in `claude/` without `.md`:

```markdown
## 8. Writing style

<!-- shared:writing-style begin (synced from kaywoz/.github, edit it there) -->
<!-- shared:writing-style end -->
```

Then add the repo to `claude/sync-targets.txt` and run the workflow. A target without markers
is skipped with a warning. Repo-specific rules stay outside the markers.

Edit the rules **here**, never in a target repo: the next sync overwrites the block.

## Shared skills

Each folder under `claude/skills/` with a `SKILL.md` is copied whole to `.claude/skills/<name>/` in every
target, no markers needed. The sync replaces that folder, so edit skills here, not in a target repo.

## Setup

The workflow needs the secret `CLAUDE_SYNC_TOKEN`: a fine-grained PAT, resource owner kaywoz,
only the target repos, permissions **Contents: read/write** and **Pull requests: read/write**.
