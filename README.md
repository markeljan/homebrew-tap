# domains.fun for Homebrew

Install the [domains.fun CLI](https://domains.fun/developers#cli) with Homebrew on macOS or Linux.

```sh
brew install markeljan/tap/domains-fun
domains-fun doctor
```

Homebrew verifies the versioned package against the SHA-256 digest in [the formula](Formula/domains-fun.rb). The bundle comes directly from [domains.fun](https://domains.fun/downloads/SHA256SUMS) and uses Homebrew’s Node.js runtime. It has no npm installation step.

## Audit a domain list offline

Start with a sample or read your own registrar export through standard input.

```sh
printf '%s\n' 'Domain,Expiry,AutoRenew' 'example.com,2031-12-01,Off' | domains-fun audit
domains-fun audit < names.csv
```

The audit prints counts by registrar, expiry window and auto-renew status. It separates past and inactive names, flags conflicts and keeps the original domain names out of the output. Use one UTF-8 CSV, TSV or text list up to 2 MB and 10,000 rows.

```sh
domains-fun audit --rates < names.csv
```

The optional `--rates` flag downloads one public price table and matches names locally. Standard Porkbun estimates are in US cents. The report shows how many prices were missing from the annual and next-30-day subtotals. Check premium prices with your registrar.

Open the [CSV combiner](https://domains.fun/domain-portfolio-import) to resolve conflicting records or create a private renewal calendar.

## Audit a Vercel team

If you already use the [Vercel CLI](https://vercel.com/docs/cli/api), check your current team from the terminal. This reads from Vercel. The audit runs locally and prints totals without domain names.

```sh
domains-fun vercel --csv | domains-fun audit
```

Append a team slug after `--csv` to select another team. The CSV includes purchases and transfers only. Project links are skipped. Expired, undated or unverified records are marked inactive. The CSV contains private domain names, so keep it out of chat and shared logs. You can also [review your Vercel export in the browser](https://domains.fun/vercel-domain-export).

Already installed an older version? Run `brew update` and `brew upgrade markeljan/tap/domains-fun`.

## Look up one domain

```sh
domains-fun plan example.com
domains-fun value example.com
domains-fun search studio
```

These commands use the public service. The plan command sends one name for an estimate and possible buyer audiences. It skips DNS. The value command can query public DNS. Estimates are a starting point for research. A listing can change after you look it up.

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
