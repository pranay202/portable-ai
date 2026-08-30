# Security policy

Please do not post undisclosed vulnerabilities in a public issue. Report launcher bugs or security concerns privately to the repository maintainers, including the affected platform, reproduction steps, and whether the issue involves host files, downloaded content, or the local Ollama API.

The local API is intentionally bound to `127.0.0.1` by the launchers. Do not change it to `0.0.0.0` for convenience unless you add appropriate access controls.

This project cannot guarantee that third-party runtimes, model files, operating systems, or USB devices are free of vulnerabilities. Keep downloaded components current and inspect URLs before use.
