# Domain docs

When exploring a domain concept, read the root `GLOSSARY.md` if it exists and the relevant decisions in `docs/adr/`. If `GLOSSARY-MAP.md` exists, use it to find the relevant glossary files instead. In a multi-context layout, also check the relevant `src/<context>/docs/adr/` directory.

Use glossary terms consistently in issue titles, tests, and proposals. If no term exists for a concept, treat that as a possible vocabulary gap. Surface conflicts with existing ADRs rather than silently overriding them.

This repository uses a single-context layout: root `GLOSSARY.md` and `docs/adr/`. Read missing docs as absent and continue; create them only when domain modeling resolves a term or decision.
