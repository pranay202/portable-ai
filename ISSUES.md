# Current issues and follow-up roadmap

This is the working analysis behind the 2026 refresh.

## Addressed in this release

- Removed deprecated successor-project messaging and renamed the user-facing product to `portable.ai`.
- Replaced stale NemoMix, Dolphin, Qwen 2.5, Llama 3.2, and Phi 3.5 presets with newer local-friendly open-weight families.
- Removed “uncensored” labels and prompts that made unsafe promises and misrepresented model behavior.
- Added explicit model/runtime license boundaries and contributor/security documentation.
- Made Linux and Windows downloads retryable and less likely to leave a partial file that looks complete.
- Added `.gitignore` rules to keep model weights, chats, credentials, and bundled binaries out of source control.

## Known limitations

- The model catalog is duplicated between PowerShell and Bash. A future improvement should generate both from one signed manifest or use `ollama pull` model tags directly.
- GGUF quantization links point to community mirrors. A future release should pin exact revisions and publish SHA-256 checksums before download.
- AnythingLLM and Ollama are fetched from “latest” URLs, so reproducibility and rollback are limited.
- The launchers terminate processes by broad image name in some paths; this can affect another Ollama or AnythingLLM instance on the host. Process ownership/PID files should be used instead.
- The macOS path downloads a Silicon DMG only; Intel support and a checksum-verified universal path should be added.
- No automated cross-platform integration test can currently boot the full GUI and model stack in CI without large downloads.
