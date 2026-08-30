# portable.ai

Portable, private local AI for Windows, macOS, and Linux. `portable.ai` keeps the launcher, Ollama data, downloaded model files, and AnythingLLM workspace together so you can carry a local assistant on a USB drive or run it from any ordinary folder.

## What changed in this refresh

The original project was branded “Portable Uncensored AI”, pointed at an archived successor project, and shipped a stale model menu. This repository is now maintained as `portable.ai`: it uses current open-weight presets, neutral system prompts, clearer limitations, safer downloads, and contributor/legal documentation.

## Included model presets

The installers fetch Q4_K_M GGUF files and import them into Ollama. Model weights are not included in this repository.

| Preset | Approx. size | Strength | Upstream/license |
| --- | ---: | --- | --- |
| Qwen3 4B Instruct | 2.5 GB | Daily tasks; compact default | [Qwen3](https://huggingface.co/Qwen/Qwen3-4B-Instruct-2507), Apache-2.0 |
| Gemma 3n E4B IT | 4.2 GB | Efficient multimodal work, including audio/video family support | [Gemma 3n](https://huggingface.co/google/gemma-3n-E4B-it), Gemma Terms of Use |
| DeepSeek-R1-0528 Qwen3 8B | 5.0 GB | Research, math, and deliberate reasoning | [DeepSeek-R1](https://huggingface.co/deepseek-ai/DeepSeek-R1-0528-Qwen3-8B), MIT |
| Qwen3 Coder 30B-A3B Instruct | 18.6 GB | Coding, repository work, and agentic development | [Qwen3 Coder](https://huggingface.co/Qwen/Qwen3-Coder-30B-A3B-Instruct), Apache-2.0 |
| Qwen3 VL 8B Instruct | 5.0 GB | Images, screenshots, and document understanding | [Qwen3 VL](https://huggingface.co/Qwen/Qwen3-VL-8B-Instruct), Apache-2.0 |
| GPT-OSS 20B | 11.7 GB | Tool use and general reasoning | [GPT-OSS](https://huggingface.co/openai/gpt-oss-20b), Apache-2.0 |
| Qwen3 30B-A3B Instruct 2507 | 18.6 GB | High-quality all-rounder; Mixture-of-Experts | [Qwen3](https://huggingface.co/Qwen/Qwen3-30B-A3B-Instruct-2507), Apache-2.0 |
| Mistral Small 3.2 24B Instruct | 14.3 GB | Long documents and tool-aware workflows | [Mistral Small 3.2](https://huggingface.co/mistralai/Mistral-Small-3.2-24B-Instruct-2506), Apache-2.0 |
| GLM-4.7-Flash | 18.5 GB | Agentic coding and tool use; Chinese/English | [GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash), MIT |

The catalog is duplicated in `install-core.ps1` and `linux/install-core.sh` because the supported shells do not require extra runtimes. Keep those entries synchronized when changing a preset. Community quantization URLs and upstream licenses are tracked in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## Quick start

### Windows

1. Use exFAT or NTFS; FAT32 cannot store most model files.
2. Copy this repository to the drive.
3. Run `install.bat` and choose one or more models.
4. Run `start-windows.bat`.

### macOS

Run `start-mac.command` from the drive. macOS may require allowing the downloaded app in System Settings. The launcher keeps model data in the portable folder.

### Linux

```bash
chmod +x linux/*.sh
bash linux/preflight-check.sh
```

The preflight check verifies the removable drive, filesystem, free space, and speed before starting installation. After setup, run `bash start-linux.sh` from the USB root.

## Requirements and expectations

- Internet is required only for first-time downloads and updates.
- A 16 GB drive is a practical minimum for one small model; 32 GB or more is recommended.
- Compact 4B models generally need 8 GB system RAM; 8B models need about 12 GB; the 20–30B presets need substantially more RAM/VRAM. Actual use depends on quantization, context length, and the host.
- CPU inference works, but a fast USB 3 drive and a supported GPU improve startup and response time.
- Local does not mean infallible: models can hallucinate, produce unsafe output, or have license/use restrictions. Review the upstream model terms before redistribution or commercial use.

## Privacy and portability

The launchers set Ollama, AnythingLLM, Electron, and XDG data paths inside the portable directory. This is designed to minimize host writes, but operating systems and third-party applications can still create unavoidable caches, quarantine records, logs, or temporary files. Do not use this project as a guarantee of forensic zero-trace operation.

Do not expose Ollama's local API beyond `127.0.0.1` without adding authentication and understanding the security implications.

## Project layout

```text
portable.ai/
├── install.bat / install-core.ps1       Windows installer
├── start-windows.bat                    Windows launcher
├── start-mac.command                    macOS launcher
├── linux/                                Linux installer, preflight, launcher
├── models/                               Created at install time; model weights stay out of git
├── CONTRIBUTING.md                       Contributor workflow
├── THIRD_PARTY_NOTICES.md                Runtime/model/license notices
├── SECURITY.md                           Responsible disclosure guidance
└── LICENSE                               MIT license for this repository
```

## Contributing

Issues, documentation improvements, portability fixes, tests, model catalog updates, and new launchers are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) first. Please do not commit model weights, installer binaries, user data, credentials, or generated `anythingllm_data`/`ollama/data` directories.

## License

The launcher and documentation in this repository are released under the MIT License. Dependencies, runtimes, model weights, model quantizations, and trademarks remain subject to their own licenses and notices. See [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Copyright © 2026 portable.ai contributors.
