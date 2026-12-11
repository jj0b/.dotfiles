When you open a pull request, include every section that repository's pull request template and AGENTS.md require.

If those require a `## User-facing` section, include it. Write one or two sentences a person using the product would understand, or `None` for internal work. Anthos UI and API pull requests require it. `None` is the right text for refactors, migrations, CI, tests, and API changes that only support a screen landing in another pull request.

In Rex, close a pane with `rex block close <block-id>`. Never run `rex kill` unless the user asks to end a named session: it ends the whole session, and given a block ID it ends the session containing that block. Check `--help` before using a Rex command you are unsure of, and never chain a fallback onto one.

Start any long-running process (API, UI dev server, database, AMSL worker) in a visible Rex pane, not as a background shell task: `rex run --split=below --ratio 30 --focus=false -- <command>`. Before starting one, check whether it is already serving (`lsof -nP -iTCP:<port> -sTCP:LISTEN`) and reuse it if so; never start a second copy on another port. When you finish, close only the panes you opened, with `rex block close <block-id>`, and say in your final report which you started and which you left running.
