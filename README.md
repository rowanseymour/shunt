<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/banner-dark.svg">
  <img src="docs/banner-light.svg" alt="Shunt — route every link to the right browser">
</picture>

A macOS menu bar app that acts as your default browser and routes each link to a *real* browser based on rules.

<p align="center">
  <img src="docs/settings.png" width="560" alt="Shunt settings window showing routing rules">
</p>

## How it works

Shunt registers as a handler for `http`/`https` URLs. When you set it as your default browser, every link you click outside a browser is sent to Shunt, which matches it against an ordered list of rules (first match wins) and forwards it to the chosen browser. Anything unmatched goes to a fallback browser.

Local HTML files are routed too. They have no host for a pattern to match, so only rules based purely on the source app apply to them.

A rule matches on a URL pattern, the app the link was clicked in, or both. Patterns use `*` as a wildcard and can narrow to a path as well as a host:

| Pattern | Matches |
| --- | --- |
| `*.atlassian.net` | any subdomain, plus the bare `atlassian.net` |
| `github.com` | any URL on that host |
| `github.com/nyaruka/*` | one section of a host, plus the bare `github.com/nyaruka` |

Matching is case-insensitive and ignores query strings.

For Chromium-based browsers (Chrome, Edge, Brave, Vivaldi, …) a rule can also target a specific browser profile, so work links can open in your work profile and everything else in your personal one.

A rule can additionally ask for a private window. This is independent of the profile, so a rule can open an incognito window of a particular profile. It works for the Chromium browsers and Firefox; Safari has no way to be told this from outside, so the option isn't offered for it.

Config is stored as JSON in `~/Library/Application Support/Shunt/config.json`.

## Building

Requires macOS 14+ and the Xcode Command Line Tools (full Xcode not needed).

```bash
bin/build     # builds build/Shunt.app
bin/run       # builds and launches it
bin/install   # builds and installs to /Applications
bin/dmg       # builds and packages build/Shunt.dmg
bin/screenshot # recaptures docs/settings.png from example data
bin/test      # runs the tests
```

## License

GPL-3.0 — see [LICENSE](LICENSE).
