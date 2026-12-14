---
name: anthos-pr-review
description: >-
  Rebase, review, and update an Anthos pull request, then run that repo's
  checks. Use when the user invokes /anthos-pr-review with a
  repo (api, ui, infra, amsl) and a pull request number, or asks to review
  and rebase a pull request on anthos-api-v1, anthos-ui-v1, anthos-infra-v1,
  or AMSL.jl.
disable-model-invocation: true
argument-hint: <api|ui|infra|amsl> <pr-number>
---

# Anthos pull request review

Invoking this skill authorizes commits on the pull request branch, and `git push --force-with-lease` of that branch after a rebase. It does not authorize a force-push of `main` or `master`.

The words after `/anthos-pr-review` are the arguments: a repo, then a pull request number (`api 271`, `anthos-ui-v1 #225`, or a GitHub pull request URL). A branch name is optional. Ignore it and take the head branch from `gh pr view`. If the current directory is inside one of the four, a bare number is enough. Otherwise, if no repo was given, ask which one.

| Argument | Repo | Directory |
|---|---|---|
| `api`, `anthos-api-v1` | anthos-api-v1 | `~/Code/Anthos/anthos-api-v1` |
| `ui`, `anthos-ui-v1` | anthos-ui-v1 | `~/Code/Anthos/anthos-ui-v1` |
| `infra`, `anthos-infra-v1` | anthos-infra-v1 | `~/Code/Anthos/anthos-infra-v1` |
| `amsl`, `AMSL.jl` | AMSL.jl | `~/Code/Anthos/AMSL.jl` |

Use the current checkout or open workspace path when it is that repo. Work only in that repo.

## Goal

Leave the pull request rebased on `origin/main` with only its own commits, its real problems fixed, that repo's checks passing, and a body that matches what it now does. Read and follow that repo's `AGENTS.md` before editing.

## How

- Read the pull request (`gh pr view <n> --json title,body,headRefName`) so conflict resolution and fixes follow its purpose.
- Fetch `origin` and check out the head branch. If checkout would overwrite local changes, stop and ask. Do not stash unless the user confirms.
- Rebase onto `origin/main` unless `git log origin/main..HEAD` is already exactly the pull request's own commits.
- Review the whole pull request once, after the rebase:
  - **Claude Code:** invoke the `code-review` skill with `high origin/main...HEAD`, so it covers unpushed commits and not only uncommitted changes.
  - **Cursor:** run Bugbot by following the review-bugbot skill. Its instruction to stop after findings does not apply here.

  Fix the real findings. Decline one that is wrong or outside the pull request's purpose and say why: the scope is the author's, and unrequested changes make the pull request harder to review.
- When the checks pass, commit and push. Use `--force-with-lease` only when the rebase rewrote published commits.

## Done means

- That repo's checks (below) pass on the final commit. Run them after the review even when it changed no code, so a failing suite becomes a finding.
- The body matches the result and keeps every section the repo's template and `AGENTS.md` require, including `## User-facing`.
- The report says what you fixed, what you declined and why, and the check results. Declined and out-of-scope findings go in the report, not the pull request body.

## Repo checks

**api.** Follow `AGENTS.md`. `make format`, `make lint`, and `make migrate-test` must pass. Run new or modified unit tests. Do not run `make unit-ci`: it is unreliable on a developer machine (see `AGENTS.md`), and CI runs the full suite.

**ui.** Follow `AGENTS.md`. Run every command in the Testing section of `.github/pull_request_template.md`, including e2e, using those commands as written. The template is the source of truth for the commands. E2E uses the API on Postgres via `make run-e2e` in anthos-api-v1, then `npm run dev` in anthos-ui-v1, then `npm test` in `anthos-ui-v1/e2e/`. Do not use `make run` for that API. `make run-e2e` and `npm run dev` do not exit, so start each in its own Rex pane as the global instructions describe (reusing one already serving), wait until it is serving, and close the panes you started when e2e finishes.

**infra.** Follow `AGENTS.md`. The stacks have no test suite. When the pull request touches `jobs/`, run that job's tests (see `jobs/README.md`). Do not run `pulumi up`. Do not claim a stack was applied.

**amsl.** Follow `AGENTS.md`. Before changing compiler or worker code, read the amsl-development skill it points at. Run `make worker-unit`. When the pull request changes `src/`, also run `make test` and `make coverage` before pushing. If `worker-unit` is cancelled rather than failed, re-run it once before hunting for a cause.
