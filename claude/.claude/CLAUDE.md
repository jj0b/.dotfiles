When you open a pull request, include every section that repository's pull request template and AGENTS.md require.

If those require a `## User-facing` section, include it. Write one or two sentences a person using the product would understand, or `None` for internal work. Anthos UI and API pull requests require it. `None` is the right text for refactors, migrations, CI, tests, and API changes that only support a screen landing in another pull request.

In Rex, close a pane with `rex block close <block-id>`. Never run `rex kill` unless the user asks to end a named session: it ends the whole session, and given a block ID it ends the session containing that block. Check `--help` before using a Rex command you are unsure of, and never chain a fallback onto one.
