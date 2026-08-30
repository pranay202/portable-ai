# Third-party notices

`portable.ai` is an orchestration and launcher project. It does not include third-party model weights or vendor binaries in the repository. Installers download them at runtime from their published sources.

| Component | Role | Source | License/terms |
| --- | --- | --- | --- |
| Ollama | Local model runtime | [ollama/ollama](https://github.com/ollama/ollama) | [MIT](https://github.com/ollama/ollama/blob/main/LICENSE) |
| AnythingLLM Desktop | Local chat/RAG interface | [AnythingLLM](https://github.com/Mintplex-Labs/anything-llm) | [MIT](https://github.com/Mintplex-Labs/anything-llm/blob/master/LICENSE) |
| Qwen3 4B | Model weights | [Qwen model card](https://huggingface.co/Qwen/Qwen3-4B-Instruct-2507) | Apache-2.0 |
| Gemma 3n E4B | Model weights | [Google model card](https://huggingface.co/google/gemma-3n-E4B-it) | [Gemma Terms](https://ai.google.dev/gemma/terms) |
| DeepSeek-R1-0528 Qwen3 8B | Model weights | [DeepSeek model card](https://huggingface.co/deepseek-ai/DeepSeek-R1-0528-Qwen3-8B) | MIT, subject to upstream notices |
| Qwen3 Coder 30B-A3B | Model weights | [Qwen model card](https://huggingface.co/Qwen/Qwen3-Coder-30B-A3B-Instruct) | Apache-2.0 |
| Qwen3 VL 8B | Model weights | [Qwen model card](https://huggingface.co/Qwen/Qwen3-VL-8B-Instruct) | Apache-2.0 |
| GPT-OSS 20B | Model weights | [OpenAI model card](https://huggingface.co/openai/gpt-oss-20b) | Apache-2.0 |
| Qwen3 30B-A3B Instruct | Model weights | [Qwen model card](https://huggingface.co/Qwen/Qwen3-30B-A3B-Instruct-2507) | Apache-2.0 |
| Mistral Small 3.2 | Model weights | [Mistral model card](https://huggingface.co/mistralai/Mistral-Small-3.2-24B-Instruct-2506) | Apache-2.0 |
| GLM-4.7-Flash | Model weights | [Z.ai model card](https://huggingface.co/zai-org/GLM-4.7-Flash) | MIT |

The Q4_K_M files used by the presets are third-party quantizations. Their exact repository and URL are present in the installer source. Verify the quantizer's repository license and checksum before mirroring or redistributing a file. Model names and logos are trademarks of their respective owners.
