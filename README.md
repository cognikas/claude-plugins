# Cognikas plugins for Claude Code

The `cognikas` plugin marketplace: one place to install every Cognikas plugin for
[Claude Code](https://code.claude.com). Most plugins live in their own repository. Small plugins made only of skills
live here, under `plugins/`. The catalog is `.claude-plugin/marketplace.json`.

## Install

In Claude Code:

```text
/plugin marketplace add cognikas/claude-plugins
/plugin install <plugin>@cognikas
```

From a terminal:

```bash
claude plugin marketplace add cognikas/claude-plugins
claude plugin install <plugin>@cognikas
```

## Plugins

| Plugin | What it does | Install | Source | License |
|---|---|---|---|---|
| `aws-signin` | Sign in to AWS from the command line without handling secrets: IAM Identity Center, `aws login`, device code from your phone, roles with MFA | `aws-signin@cognikas` | [cognikas/aws-signin](https://github.com/cognikas/aws-signin) | MIT |
| `collab-channel` | Live channel between interactive Claude Code sessions: messages by topic, presence, shared context, file claims | `collab-channel@cognikas` | [cognikas/collab-plugin](https://github.com/cognikas/collab-plugin) | Apache-2.0 |
| `lean-orchestration` | Keep token use low on large, multi-agent tasks: fresh short-lived subagents, capped work streams, the right model per kind of work, reviews matched to risk, a daily budget and a token report | `lean-orchestration@cognikas` | [plugins/lean-orchestration](plugins/lean-orchestration) | MIT |
| `open-lienzo` | Local, git-versioned copy of your claude.ai artifacts and a viewer for it | `open-lienzo@cognikas` | [cognikas/open-lienzo](https://github.com/cognikas/open-lienzo) | MIT |
| `save-point` | Save where a session is before you compact, clear, restart or stop: a handoff file that stands on its own, the line to type next, and a suggested and an alternative way to continue | `save-point@cognikas` | [plugins/save-point](plugins/save-point) | MIT |
| `session-orchestration` | Run one project across several open sessions: one orchestrator, specialized workers, your rules, one place for approvals, a shared folder for state and handoffs, a queue for shared code and an integration branch | `session-orchestration@cognikas` | [plugins/session-orchestration](plugins/session-orchestration) | MIT |
| `unbloat-windows` | Find and remove Windows bloatware with you choosing every removal: Store apps, maker promos, antivirus leftovers, ads and suggestions, apps for new accounts and OneDrive, in green, yellow and red lists, with a re-check after Windows updates | `unbloat-windows@cognikas` | [plugins/unbloat-windows](plugins/unbloat-windows) | MIT |

## Already have a `cognikas` marketplace?

Earlier, the `cognikas` marketplace came from `cognikas/collab-plugin`. To move it here and keep what you have
installed, including `collab-channel`'s settings and channel membership:

1. In `~/.claude/settings.json` (`%USERPROFILE%\.claude\settings.json` on Windows), find
   `extraKnownMarketplaces` → `cognikas` → `source` and change `"repo": "cognikas/collab-plugin"` to
   `"repo": "cognikas/claude-plugins"`.
2. Run:

   ```bash
   claude plugin marketplace add cognikas/claude-plugins
   ```

Without step 1, the add fails with `its source doesn't match its extraKnownMarketplaces entry`. Plugin IDs don't
change (`collab-channel@cognikas`), so the `--dangerously-load-development-channels plugin:collab-channel@cognikas`
flag keeps working. Restart open sessions to pick up new plugins.

Don't run `/plugin marketplace remove cognikas` to switch. Removing a marketplace uninstalls its plugins and deletes
their saved settings and data.

## Updates

```text
/plugin marketplace update cognikas
```

This refreshes the catalog and updates the plugins installed from it. To update automatically, turn on auto-update
for `cognikas` in `/plugin`, on the Marketplaces tab.

## For a team

Commit this to a project's `.claude/settings.json`. Teammates get the marketplace when they trust the folder, then
install the plugins they want:

```json
{
  "extraKnownMarketplaces": {
    "cognikas": {
      "source": { "source": "github", "repo": "cognikas/claude-plugins" }
    }
  }
}
```

## Adding a plugin

1. The plugin repository needs `.claude-plugin/plugin.json` with a `name` and a `version`. Bump the `version` on
   every release, because users stay on their cached copy until it changes.
2. Add an entry to `.claude-plugin/marketplace.json`. Its `name` must match `plugin.json`:

   ```json
   { "name": "<plugin>", "source": { "source": "github", "repo": "cognikas/<repo>" }, "description": "..." }
   ```

   A plugin kept in this repository uses a relative path: `"source": "./plugins/<plugin>"`.

   If the plugin sits in a subfolder of its repository, use `git-subdir` with a full HTTPS URL. The `owner/repo`
   shorthand clones over SSH and fails for anyone without GitHub SSH keys:

   ```json
   { "name": "<plugin>", "source": { "source": "git-subdir", "url": "https://github.com/cognikas/<repo>.git", "path": "plugin" }, "description": "..." }
   ```

3. Check it: `claude plugin validate .`, then `claude plugin marketplace add ./` and
   `claude plugin install <plugin>@cognikas`.

Plugins listed here are public. A plugin in a private repository installs only for people with access to that
repository.

## License

The catalog is [MIT](LICENSE). Each plugin has its own license, shown in the table above.
