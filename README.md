# domains.fun for Homebrew

Install the [domains.fun CLI](https://domains.fun/developers#cli) with Homebrew on macOS or Linux.

```sh
brew install markeljan/tap/domains-fun
domains-fun doctor
```

Homebrew verifies the versioned package against the SHA-256 digest in [the formula](Formula/domains-fun.rb). The bundle comes directly from [domains.fun](https://domains.fun/downloads/SHA256SUMS) and uses Homebrew’s Node.js runtime. It has no npm installation step.

## Look up one domain

```sh
domains-fun value example.com
domains-fun search studio
```

Both commands use the public service. Estimates are a starting point for research. A listing can change after you look it up.

## Review a private portfolio

```sh
domains-fun portfolio
domains-fun renewals
domains-fun offers
```

Each private command asks for approval in your browser. You can choose a sample workspace to try the flow. Use `domains-fun --help` for private import commands. Keep account keys out of shell commands, chat and shared logs.

[Connect an assistant](https://domains.fun/agents) · [Documentation](https://domains.fun/docs) · [Privacy](https://domains.fun/privacy) · [Support](https://domains.fun/support)

## Update or remove

```sh
brew update
brew upgrade markeljan/tap/domains-fun
```

```sh
brew uninstall markeljan/tap/domains-fun
brew untap markeljan/tap
```

Removing the CLI leaves your online portfolio unchanged. The package includes the domains.fun connector license and dependency notices.
