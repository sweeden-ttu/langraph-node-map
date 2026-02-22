# GitHub Automation

## Daily Sync Script

See `scripts/daily-github-sync.sh`

## Automation Workflows

### Scheduled Sync

```yaml
name: Daily GitHub Sync
on:
  schedule:
    - cron: '0 0 * * *'
```

### Manual Sync

Run the sync script manually:

```bash
./scripts/daily-github-sync.sh
```

## Authentication

Set up GitHub token:

```bash
export GITHUB_TOKEN="your_token_here"
```
