# mealie-legacy-cpu

Mealie rebuilt to run on CPUs without x86-64-v2 support (SSE4.1/SSE4.2), such as the AMD A6-3670 (Llano/K10).

Upstream images use NumPy wheels built for X86_V2, which crash on start on these CPUs with
`RuntimeError: NumPy was built with baseline optimizations: (X86_V2)`. This repo recompiles
NumPy with no CPU baseline on top of the official image. Nothing else changes.

## How it works
- A daily GitHub Action checks Mealie's latest release.
- If `ghcr.io/<owner>/mealie:<tag>` doesn't exist yet, it builds it, confirms that NumPy has no CPU baseline and that Mealie imports, then pushes `:<tag>` and `:latest`.
- To build a specific tag or force a rebuild: Actions → Build Mealie (legacy CPU) → Run workflow.

## One-time setup
1. Push this repo to GitHub. Keep it public so Actions minutes and GHCR storage are free.
2. Run the workflow once by hand.
3. Go to your GitHub profile → Packages → mealie → Package settings, and set the visibility to **Public** so Unraid can pull without logging in.
4. In Unraid, set the Mealie container's Repository to `ghcr.io/<owner>/mealie:<tag>`.

## Notes
- **Back up appdata before you change versions.** New Mealie versions run database migrations, and you can't roll back without the backup.
- Pinning a specific tag is safer than `:latest`.
- GitHub turns off scheduled workflows after 60 days with no repo activity. If builds stop, re-enable the workflow on the Actions tab.
