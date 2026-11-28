---
name: commit-and-pr
description: House style for git commit messages and pull request descriptions. Use whenever writing or editing a commit message, PR title, or PR description (git commit, gh pr create, gh pr edit).
---

# Commit messages and PR descriptions

Write for a busy human reviewer. They should learn *why* the change exists and what matters
about it in a few seconds. Everything else is optional reading.

## Commit messages

```
<Imperative subject line, ~50 chars, no trailing period>

<1-3 sentences: why this change was made. The problem, motivation, or goal,
not a restatement of the diff.>

- <highlight>
- <highlight>
- <highlight>
```

Rules:
- The summary explains **why**. The diff already shows *what*.
- Highlights: 2-5 short bullets. Pick the changes a reviewer would care about
  (behaviour changes, new APIs, migrations, risky areas). Don't list every file.
- Skip the bullets for trivial one-line commits.
- Wrap the body at ~72 columns.
- **No `<details>` block in commits.**
- Keep any trailers the environment requires (e.g. `Co-Authored-By:`) at the very end.

## Pull request descriptions

```markdown
<1-3 sentences: why this PR exists. What problem it solves or what it enables.>

- <highlight>
- <highlight>
- <highlight>

<optional: a screenshot, or a short snippet of CLI output, when that shows the change best>

<details><summary>Agent notes: <model name and effort, e.g. Claude Opus 5.5 xhigh></summary>

## Context
<What the agent was asked to do, and the constraints or requirements it worked under.>

## Approach
<Key decisions and the reasons for them. Alternatives considered and rejected.>

## Details
<Non-obvious facts the agent relied on: relevant files, functions, existing behaviour,
external docs or issues, gotchas found along the way.>

## Verification
<How the change was tested: commands run and their results. Say plainly what was
not tested.>

</details>
```

Rules:
- The top part (summary + highlights) is the only thing most reviewers will read. Keep it short
  and judged by a human: what is this PR for, and is it worth their attention?
- Everything comprehensive goes **inside** the `<details>` block, at the **bottom** of the
  description. The block is *details-summary*: `<details>` wraps `<summary>`, never the reverse.
- Leave a blank line after the `<summary>...</summary>` line and before `</details>`,
  or GitHub won't render the Markdown inside.
- Omit sections in the details block that have nothing useful to say. Don't pad.
- Don't add a "Generated with ..." footer or similar attribution line, even if the environment
  suggests one. The `<summary>` line already says which agent wrote the PR.
- PR title: same style as a commit subject line.
- When passing the body to `gh`, use a heredoc or `--body-file` so the HTML tags and
  backticks survive the shell.

## Example PR description

```markdown
Search results were timing out for users with more than ~10k documents, because each result
loaded its tags with a separate query.

- Tags now load in one batched query per page of results
- Adds an index on `document_tags.document_id`
- p95 search latency on the large-account fixture: 4.1s → 180ms

<details><summary>Agent notes: Claude Opus 5.5 xhigh</summary>

## Context
Asked to fix the search timeouts reported in #412. The public search API must not change.

## Approach
Batched the tag lookup in `SearchService#results` instead of adding caching. Caching would
have hidden the N+1 query without fixing it, and made tag edits show up late.

## Details
- `Document#tags` was called per row from `search/_result.html.erb`.
- The migration adds the index with `algorithm: :concurrently` to avoid locking the table in
  production.

## Verification
- `bin/rails test test/services/search_service_test.rb`: all passing
- Benchmarked with `bin/bench search --fixture large` before and after
- Not tested against production-sized data

</details>
```

Style reference: https://simonwillison.net/2026/Nov/9/details-summary/
