# Contributing to portable.ai

Thanks for helping make local AI easier to carry and run. Small, focused pull requests are easiest to review.

## Before you start

- Read the README and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
- Search existing issues before opening a duplicate.
- Never commit model weights, downloaded binaries, personal chats, `.env` files, or USB-generated data.

## Good contribution areas

- Reproducible fixes for Windows, macOS, and Linux launchers.
- Model catalog updates with upstream model-card and license links.
- Safer download, checksum, cleanup, and error handling.
- Documentation, accessibility, and troubleshooting improvements.
- Tests that run without downloading multi-gigabyte weights.

## Development workflow

1. Fork the repository and create a focused branch.
2. Make the smallest complete change.
3. If you change a model, update both installer catalogs, README, and third-party notices.
4. Run syntax checks where available:

   ```powershell
   $p = [System.Management.Automation.Language.Parser]::ParseFile((Resolve-Path .\install-core.ps1), [ref]$null, [ref]$null)
   if ($p) { 'PowerShell parsed successfully' }
   ```

   ```bash
   bash -n linux/install-core.sh linux/install.sh linux/preflight-check.sh linux/start-linux.sh
   ```

5. Describe platforms tested, files changed, and any manual test limitations in the pull request.

## Model catalog policy

Prefer actively maintained open-weight models with a clearly published license and a practical local quantization. Do not label a model “uncensored”; describe its capabilities and limitations accurately. Never imply that `portable.ai` endorses a model or that all model licenses are MIT.

## Commit and review expectations

Use a clear imperative subject, for example `Refresh Qwen preset` or `Document macOS quarantine issue`. Reviewers should be able to understand why a change is safe without downloading a model.
