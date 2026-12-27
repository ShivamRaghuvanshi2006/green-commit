# green-commit

A small GitHub Actions workflow that updates `update.md` once per day.

## Schedule

The workflow runs daily at **00:00 India Standard Time (IST)** (18:30 UTC). GitHub Actions schedules use UTC. You can also start it manually from **Actions → Auto Commit → Run workflow**.

## Setup

1. Ensure GitHub Actions are enabled for this repository.
2. Open **Settings → Actions → General → Workflow permissions**.
3. Select **Read and write permissions**, then save. The workflow also requests the minimum required `contents: write` permission.
4. Open **Actions → Auto Commit** and use **Run workflow** to test it.

No personal access token, API key, or extra secret is required. The workflow uses the repository-scoped `GITHUB_TOKEN` provided by GitHub Actions.

## What it does

- Writes the current India-time timestamp to `update.md`.
- Uses a random maintenance-style commit message.
- Commits only `update.md`, and exits without a commit if there are no staged changes.
- Pushes to the branch on which the workflow was started.
- Runs only on its schedule or manual dispatch. It does not run on push, so its own commit cannot create a workflow loop.
- Does not force-push.

## Commit attribution

The script sets the commit name to `Shivam Raghuvanshi` and the email to `raghuvanshishivam2006@gmail.com`. For GitHub to attribute commits to your profile, that email must be verified and associated with your GitHub account. If you use GitHub's noreply address instead, replace the email in `task.sh` with the exact address shown under **GitHub Settings → Emails**.

## Notes

This automation creates a timestamped repository update. It is not a substitute for meaningful project work, and it should not be represented as development work that was not performed.
