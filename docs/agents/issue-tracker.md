# Issue tracker: GitHub

Issues and specs live in this repository's GitHub Issues. Use `gh` from the repository root; it infers the target repository from the Git remote. Before the first issue-creation write in a session, verify the target with `gh repo view --json nameWithOwner` and confirm it is this repository.

## Conventions

- Create: `gh issue create --title "..." --body "..."`.
- Read: `gh issue view <number> --json number,title,body,labels,comments`.
- List: `gh issue list --state open`; add label/state filters as needed.
- Comment: `gh issue comment <number> --body "..."`.
- Label: `gh issue edit <number> --add-label "..."` or `--remove-label "..."`
- Close: explain the resolution in a comment, then run `gh issue close <number>`.
- Blocking: use native GitHub issue dependencies when available. Otherwise, add `Blocked by: #<number>` near the top of the issue body. A ticket is unblocked when every blocker is closed.
- Sub-issues: link child issues with GitHub sub-issues when available; otherwise add `Part of #<parent>` to the child body.
- File issues only in this repository, never in the skills-source repository.

## Pull requests as a triage surface

**No.** Treat issues, not external pull requests, as triage requests by default.
