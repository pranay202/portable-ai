# ================================================================
# portable.ai - AUTOMATED USB SETUP SCRIPT
# ================================================================
# Multi-Model Edition: Choose one or more AI models to install!
# Supports preset models + custom HuggingFace GGUF downloads.
# ================================================================

$ErrorActionPreference = "Continue"
$USB_Drive = Split-Path -Parent $MyInvocation.MyCommand.Path

# -----------------------------------------------------------------
# MODEL CATALOG (Q4_K_M GGUF presets; see README for use-case guidance)
# -----------------------------------------------------------------
$ModelCatalog = @(
    @{
        Num      = 1
        Name     = "Qwen3 4B Instruct"
        File     = "Qwen3-4B-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/Qwen_Qwen3-4B-GGUF/resolve/main/Qwen3-4B-Q4_K_M.gguf"
        Size     = "2.5"
        MinBytes = 2000000000
        Local    = "qwen3-4b-local"
        Label    = "DAILY"
        Badge    = "RECOMMENDED"
        Prompt   = "You are a helpful, accurate, and honest AI assistant."
    },
    @{
        Num      = 2
        Name     = "Gemma 3n E4B IT"
        File     = "google_gemma-3n-E4B-it-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/google_gemma-3n-E4B-it-GGUF/resolve/main/google_gemma-3n-E4B-it-Q4_K_M.gguf"
        Size     = "4.2"
        MinBytes = 3500000000
        Local    = "gemma3n-e4b-local"
        Label    = "MULTIMODAL"
        Badge    = "MOBILE / AUDIO"
        Prompt   = "You are a helpful, safe, and honest AI assistant."
    },
    @{
        Num      = 3
        Name     = "DeepSeek-R1-0528 Qwen3 8B"
        File     = "deepseek-ai_DeepSeek-R1-0528-Qwen3-8B-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/deepseek-ai_DeepSeek-R1-0528-Qwen3-8B-GGUF/resolve/main/deepseek-ai_DeepSeek-R1-0528-Qwen3-8B-Q4_K_M.gguf"
        Size     = "5.0"
        MinBytes = 4200000000
        Local    = "deepseek-r1-0528-8b-local"
        Label    = "RESEARCH"
        Badge    = "REASONING"
        Prompt   = "You are a careful reasoning assistant. Give concise answers and show useful reasoning summaries without exposing private chain-of-thought."
    },
    @{
        Num      = 4
        Name     = "Qwen3 Coder 30B-A3B Instruct"
        File     = "Qwen3-Coder-30B-A3B-Instruct-Q4_K_M.gguf"
        URL      = "https://huggingface.co/unsloth/Qwen3-Coder-30B-A3B-Instruct-GGUF/resolve/main/Qwen3-Coder-30B-A3B-Instruct-Q4_K_M.gguf"
        Size     = "18.6"
        MinBytes = 16000000000
        Local    = "qwen3-coder-30b-local"
        Label    = "CODING"
        Badge    = "MOE / AGENTIC"
        Prompt   = "You are an expert software engineering assistant. Write correct, maintainable code and explain important trade-offs concisely."
    },
    @{
        Num      = 5
        Name     = "Qwen3 VL 8B Instruct"
        File     = "Qwen3-VL-8B-Instruct-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/Qwen_Qwen3-VL-8B-Instruct-GGUF/resolve/main/Qwen3-VL-8B-Instruct-Q4_K_M.gguf"
        Size     = "5.0"
        MinBytes = 4200000000
        Local    = "qwen3-vl-8b-local"
        Label    = "VISION"
        Badge    = "IMAGES / DOCS"
        Prompt   = "You are a helpful multimodal assistant. Analyze text and images carefully, state uncertainty when appropriate, and answer clearly."
    },
    @{
        Num      = 6
        Name     = "GPT-OSS 20B"
        File     = "openai_gpt-oss-20b-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/openai_gpt-oss-20b-GGUF/resolve/main/openai_gpt-oss-20b-Q4_K_M.gguf"
        Size     = "11.7"
        MinBytes = 10000000000
        Local    = "gpt-oss-20b-local"
        Label    = "AGENT"
        Badge    = "TOOLS / REASONING"
        Prompt   = "You are a helpful, accurate, and honest AI assistant. Use tools only when they are available and useful."
    },
    @{
        Num      = 7
        Name     = "Qwen3 30B-A3B Instruct 2507"
        File     = "Qwen_Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/Qwen_Qwen3-30B-A3B-Instruct-2507-GGUF/resolve/main/Qwen_Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf"
        Size     = "18.6"
        MinBytes = 16000000000
        Local    = "qwen3-30b-a3b-local"
        Label    = "ALL-ROUND"
        Badge    = "HIGH QUALITY"
        Prompt   = "You are a helpful, accurate, and honest AI assistant."
    },
    @{
        Num      = 8
        Name     = "Mistral Small 3.2 24B Instruct"
        File     = "mistralai_Mistral-Small-3.2-24B-Instruct-2506-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/mistralai_Mistral-Small-3.2-24B-Instruct-2506-GGUF/resolve/main/mistralai_Mistral-Small-3.2-24B-Instruct-2506-Q4_K_M.gguf"
        Size     = "14.3"
        MinBytes = 12000000000
        Local    = "mistral-small-3.2-local"
        Label    = "LONG CONTEXT"
        Badge    = "LONG CONTEXT"
        Prompt   = "You are Mistral Small, a helpful, precise, and honest AI assistant."
    },
    @{
        Num      = 9
        Name     = "GLM-4.7-Flash"
        File     = "zai-org_GLM-4.7-Flash-Q4_K_M.gguf"
        URL      = "https://huggingface.co/bartowski/zai-org_GLM-4.7-Flash-GGUF/resolve/main/zai-org_GLM-4.7-Flash-Q4_K_M.gguf"
        Size     = "18.5"
        MinBytes = 16000000000
        Local    = "glm-4.7-flash-local"
        Label    = "AGENT"
        Badge    = "CODING / TOOLS"
        Prompt   = "You are a capable agentic assistant. Solve tasks carefully, use tools only when available, and give concise, verifiable results."
    }
)

# -----------------------------------------------------------------
# HELPER: Check USB free space (returns GB)
# -----------------------------------------------------------------
function Get-USBFreeSpaceGB {
    try {
        $driveLetter = (Get-Item $USB_Drive).PSDrive.Name
        $drive = Get-PSDrive $driveLetter -ErrorAction SilentlyContinue
        if ($drive) {
            return [math]::Round($drive.Free / 1GB, 1)
        }
    } catch {}
    return -1
}

# -----------------------------------------------------------------
# HELPER: Verify downloaded file size
# -----------------------------------------------------------------
function Test-DownloadedFile {
    param([string]$Path, [long]$MinSize)
    if (-Not (Test-Path $Path)) { return $false }
    $fileSize = (Get-Item $Path).Length
    return $fileSize -gt $MinSize
}

# ================================================================
# START
# ================================================================
Write-Host ""
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "   PORTABLE AI USB - Multi-Model Setup                    " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host ""

# Show USB free space
$freeGB = Get-USBFreeSpaceGB
if ($freeGB -gt 0) {
    Write-Host "  USB Free Space: $freeGB GB" -ForegroundColor DarkGray
    Write-Host ""
}

# =================================================================
# STEP 1: MODEL SELECTION MENU
# =================================================================
Write-Host "[1/6] Choose your AI model(s):" -ForegroundColor Yellow
Write-Host ""

foreach ($m in $ModelCatalog) {
    $numStr   = "  [$($m.Num)]"
    $nameStr  = " $($m.Name)"
    $sizeStr  = " (~$($m.Size) GB)"

    if ($m.Label -eq "CUSTOM") {
        $labelStr   = " [CUSTOM]"
        $labelColor = "Green"
    } else {
        $labelStr   = " [$($m.Label)]"
        $labelColor = "DarkCyan"
    }

    $badgeStr = ""
    if ($m.Badge) { $badgeStr = " - $($m.Badge)" }

    Write-Host $numStr  -ForegroundColor Yellow    -NoNewline
    Write-Host $nameStr -ForegroundColor White     -NoNewline
    Write-Host $sizeStr -ForegroundColor DarkGray  -NoNewline
    Write-Host $labelStr -ForegroundColor $labelColor -NoNewline
    Write-Host $badgeStr -ForegroundColor Magenta
}

Write-Host ""
Write-Host "  [C] CUSTOM - Enter your own HuggingFace GGUF URL" -ForegroundColor Green
Write-Host ""
Write-Host "  ------------------------------------------------" -ForegroundColor DarkGray
Write-Host "  Enter number(s) separated by commas  (e.g. 1,3)" -ForegroundColor Gray
Write-Host "  Type 'all' for every preset model" -ForegroundColor Gray
Write-Host "  Type 'c' to add a custom model" -ForegroundColor Gray
Write-Host "  Mix them!  (e.g. 1,3,c)" -ForegroundColor Gray
Write-Host ""

$UserChoice = Read-Host "  Your choice"

if ([string]::IsNullOrWhiteSpace($UserChoice)) {
    Write-Host ""
    Write-Host "  No input! Defaulting to [1] Qwen3 4B (recommended)..." -ForegroundColor Yellow
    $UserChoice = "1"
}

# -----------------------------------------------------------------
# Parse the user's selection
# -----------------------------------------------------------------
$SelectedModels = @()
$HasCustom = $false

# Check for 'all'
if ($UserChoice.Trim().ToLower() -eq "all") {
    $SelectedModels = @($ModelCatalog)
} else {
    $tokens = $UserChoice -split ","
    foreach ($token in $tokens) {
        $t = $token.Trim().ToLower()
        if ($t -eq "c" -or $t -eq "custom") {
            $HasCustom = $true
        } elseif ($t -match '^\d+$') {
            $num = [int]$t
            $found = $ModelCatalog | Where-Object { $_.Num -eq $num }
            if ($found) {
                # Avoid duplicates
                $alreadyAdded = $SelectedModels | Where-Object { $_.Num -eq $num }
                if (-Not $alreadyAdded) {
                    $SelectedModels += $found
                }
            } else {
                Write-Host "  Invalid number '$num' - skipping (valid: 1-$($ModelCatalog.Count))" -ForegroundColor Red
            }
        } else {
            Write-Host "  Unrecognized input '$t' - skipping" -ForegroundColor Red
        }
    }
}

# -----------------------------------------------------------------
# Handle custom model input
# -----------------------------------------------------------------
if ($HasCustom) {
    Write-Host ""
    Write-Host "  ---- Custom Model Setup ----" -ForegroundColor Green
    Write-Host "  Paste a direct link to a .gguf file from HuggingFace." -ForegroundColor Gray
    Write-Host "  Example: https://huggingface.co/user/model-GGUF/resolve/main/model-Q4_K_M.gguf" -ForegroundColor DarkGray
    Write-Host ""

    $customURL = Read-Host "  GGUF URL"

    if ([string]::IsNullOrWhiteSpace($customURL)) {
        Write-Host "  No URL entered - skipping custom model." -ForegroundColor Red
    } elseif ($customURL -notmatch "\.gguf") {
        Write-Host "  WARNING: URL does not end in .gguf - this may not be a valid model file." -ForegroundColor Red
        $proceed = Read-Host "  Try anyway? (yes/no)"
        if ($proceed.Trim().ToLower() -ne "yes" -and $proceed.Trim().ToLower() -ne "y") {
            Write-Host "  Skipping custom model." -ForegroundColor Yellow
            $customURL = $null
        }
    }

    if ($customURL) {
        # Extract filename from URL
        $customFile = $customURL.Split("/")[-1].Split("?")[0]
        if (-Not $customFile.EndsWith(".gguf")) { $customFile = "$customFile.gguf" }

        $customLocalName = Read-Host "  Give it a short name (e.g. mymodel-local)"
        if ([string]::IsNullOrWhiteSpace($customLocalName)) {
            $customLocalName = "custom-local"
        }
        # Sanitize: lowercase, replace spaces with dashes
        $customLocalName = $customLocalName.Trim().ToLower() -replace '\s+', '-'
        if ($customLocalName -notmatch '-local$') { $customLocalName = "$customLocalName-local" }

        $customPrompt = Read-Host "  System prompt (press Enter for default)"
        if ([string]::IsNullOrWhiteSpace($customPrompt)) {
            $customPrompt = "You are a helpful AI assistant."
        }

        $customModel = @{
            Num      = 99
            Name     = "Custom: $customFile"
            File     = $customFile
            URL      = $customURL.Trim()
            Size     = "?"
            MinBytes = 100000000   # At least 100 MB to be considered valid
            Local    = $customLocalName
            Label    = "CUSTOM"
            Badge    = ""
            Prompt   = $customPrompt
        }

        $SelectedModels += $customModel
        Write-Host "  Custom model added!" -ForegroundColor Green
    }
}

# -----------------------------------------------------------------
# Validate we have at least one model
# -----------------------------------------------------------------
if ($SelectedModels.Count -eq 0) {
    Write-Host ""
    Write-Host "  ERROR: No models selected!" -ForegroundColor Red
    Write-Host "  Please run the installer again and pick at least one model." -ForegroundColor Red
    Write-Host ""
    Write-Host "Press any key to exit..." -ForegroundColor Yellow
    $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") | Out-Null
    exit 1
}

# -----------------------------------------------------------------
# USB space warning (if selecting 3+ models or all)
# -----------------------------------------------------------------
$totalSizeGB = 0
foreach ($m in $SelectedModels) {
    if ($m.Size -ne "?") { $totalSizeGB += [double]$m.Size }
}

if ($SelectedModels.Count -ge 3 -or $UserChoice.Trim().ToLower() -eq "all") {
    Write-Host ""
    Write-Host "  =============================================" -ForegroundColor Red
    Write-Host "  WARNING: You selected $($SelectedModels.Count) models!" -ForegroundColor Red
    Write-Host "  Estimated download: ~$totalSizeGB GB" -ForegroundColor Red
    $neededGB = [math]::Ceiling($totalSizeGB + 4)
    Write-Host "  USB drive needs at least ~$neededGB GB free!" -ForegroundColor Red

    if ($freeGB -gt 0 -and $freeGB -lt $neededGB) {
        Write-Host ""
        Write-Host "  You only have $freeGB GB free - this may NOT fit!" -ForegroundColor Yellow
    }

    Write-Host "  =============================================" -ForegroundColor Red
    Write-Host ""
    $confirm = Read-Host "  Continue? (yes/no)"
    if ($confirm.Trim().ToLower() -ne "yes" -and $confirm.Trim().ToLower() -ne "y") {
        Write-Host "  Cancelled. Run the installer again to choose fewer models." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Press any key to exit..." -ForegroundColor Yellow
        $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") | Out-Null
        exit
    }
}

# -----------------------------------------------------------------
# Show selection summary
# -----------------------------------------------------------------
Write-Host ""
Write-Host "  Selected $($SelectedModels.Count) model(s):" -ForegroundColor Green
foreach ($m in $SelectedModels) {
    $sizeInfo = if ($m.Size -ne "?") { " (~$($m.Size) GB)" } else { "" }
    Write-Host "    + $($m.Name)$sizeInfo" -ForegroundColor White
}
Write-Host ""

# =================================================================
# STEP 2: Create folder structure
# =================================================================
Write-Host "[2/6] Creating folders on USB drive..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "$USB_Drive\models" | Out-Null
New-Item -ItemType Directory -Force -Path "$USB_Drive\ollama" | Out-Null
New-Item -ItemType Directory -Force -Path "$USB_Drive\anythingllm" | Out-Null
New-Item -ItemType Directory -Force -Path "$USB_Drive\anythingllm_data" | Out-Null
New-Item -ItemType Directory -Force -Path "$USB_Drive\installer_data" | Out-Null
Write-Host "      Done." -ForegroundColor Green

# =================================================================
# STEP 3: Download selected AI models
# =================================================================
Write-Host ""
Write-Host "[3/6] Downloading AI Model(s)..." -ForegroundColor Yellow

$downloadErrors = @()
$modelIndex = 0

foreach ($m in $SelectedModels) {
    $modelIndex++
    $dest = "$USB_Drive\models\$($m.File)"
    $sizeInfo = if ($m.Size -ne "?") { "(~$($m.Size) GB)" } else { "" }

    Write-Host ""
    Write-Host "  ($modelIndex/$($SelectedModels.Count)) $($m.Name) $sizeInfo" -ForegroundColor Yellow

    # Check if already downloaded
    if (Test-DownloadedFile -Path $dest -MinSize $m.MinBytes) {
        Write-Host "      Already downloaded! Skipping..." -ForegroundColor Green
        continue
    }

    Write-Host "      Downloading... This may take a while. Do NOT close this window!" -ForegroundColor Magenta

    # Download with retry (up to 2 attempts)
    $success = $false
    for ($attempt = 1; $attempt -le 2; $attempt++) {
        if ($attempt -gt 1) {
            Write-Host "      Retry attempt $attempt..." -ForegroundColor Yellow
        }

        $part = "$dest.part"
        Remove-Item $part -Force -ErrorAction SilentlyContinue
        curl.exe -fL --ssl-no-revoke --retry 2 --retry-delay 5 --progress-bar $m.URL -o $part
        if (Test-Path $part) { Move-Item $part $dest -Force }

        if (Test-DownloadedFile -Path $dest -MinSize $m.MinBytes) {
            $success = $true
            break
        } elseif (Test-Path $dest) {
            $actualSize = [math]::Round((Get-Item $dest).Length / 1GB, 2)
            Write-Host "      File seems too small ($actualSize GB). May be incomplete." -ForegroundColor Red
        }
    }

    if ($success) {
        Write-Host "      Download complete!" -ForegroundColor Green
    } else {
        $downloadErrors += $m.Name
        Write-Host "      ERROR: Download failed for $($m.Name)!" -ForegroundColor Red
        Write-Host "      You can manually download it from:" -ForegroundColor DarkGray
        Write-Host "      $($m.URL)" -ForegroundColor DarkGray
        Write-Host "      Place the file in: $USB_Drive\models\" -ForegroundColor DarkGray
    }
}

# =================================================================
# STEP 4: Create Modelfile configuration for each model
# =================================================================
Write-Host ""
Write-Host "[4/6] Creating AI model configurations..." -ForegroundColor Yellow

foreach ($m in $SelectedModels) {
    $modelfilePath = "$USB_Drive\models\Modelfile-$($m.Local)"
    $modelfileContent = @"
FROM ./$($m.File)
PARAMETER temperature 0.7
PARAMETER top_p 0.9
SYSTEM $($m.Prompt)
"@
    Set-Content -Path $modelfilePath -Value $modelfileContent -Force -Encoding UTF8
    Write-Host "      Config: $($m.Name) -> $($m.Local)" -ForegroundColor Green
}

# Also create a legacy "Modelfile" pointing to the first selected model (backward compat)
$firstModel = $SelectedModels[0]
$legacyModelfile = @"
FROM ./$($firstModel.File)
PARAMETER temperature 0.7
PARAMETER top_p 0.9
SYSTEM $($firstModel.Prompt)
"@
Set-Content -Path "$USB_Drive\models\Modelfile" -Value $legacyModelfile -Force -Encoding UTF8

# Save installed models list for reference
$installedList = $SelectedModels | ForEach-Object { "$($_.Local)|$($_.Name)|$($_.Label)" }
Set-Content -Path "$USB_Drive\models\installed-models.txt" -Value ($installedList -join "`n") -Force -Encoding UTF8
Write-Host "      Saved model list to installed-models.txt" -ForegroundColor DarkGray

# =================================================================
# STEP 5: Download Ollama (the AI engine)
# =================================================================
Write-Host ""
Write-Host "[5/6] Downloading Ollama AI Engine..." -ForegroundColor Yellow
$OllamaURL  = "https://github.com/ollama/ollama/releases/latest/download/ollama-windows-amd64.zip"
$OllamaDest = "$USB_Drive\ollama\ollama-windows-amd64.zip"

if (Test-Path "$USB_Drive\ollama\ollama.exe") {
    Write-Host "      Ollama already installed! Skipping..." -ForegroundColor Green
} else {
    curl.exe -L --ssl-no-revoke --progress-bar $OllamaURL -o $OllamaDest

    if (Test-Path $OllamaDest) {
        Write-Host "      Extracting Ollama..." -ForegroundColor Yellow
        try {
            Expand-Archive -Path $OllamaDest -DestinationPath "$USB_Drive\ollama" -Force
            Remove-Item $OllamaDest -Force -ErrorAction SilentlyContinue
            Write-Host "      Ollama Setup Complete!" -ForegroundColor Green
        } catch {
            Write-Host "      ERROR: Failed to extract Ollama. Please extract manually." -ForegroundColor Red
            Write-Host "      File: $OllamaDest" -ForegroundColor DarkGray
        }
    } else {
        Write-Host "      ERROR: Ollama download failed!" -ForegroundColor Red
        $downloadErrors += "Ollama Engine"
    }
}

# =================================================================
# STEP 6: Download AnythingLLM (the chat interface)
# =================================================================
Write-Host ""
Write-Host "[6/6] Downloading AnythingLLM Chat Interface..." -ForegroundColor Yellow
$AnythingLLMURL = "https://cdn.anythingllm.com/latest/AnythingLLMDesktop.exe"
$InstallerDest  = "$USB_Drive\installer_data\AnythingLLMDesktop.exe"

# Check if we already extracted AnythingLLM previously
$ExistingApp = "$USB_Drive\anythingllm\AnythingLLM.exe"
if (Test-Path $ExistingApp -PathType Leaf) {
    $size = [math]::Round((Get-Item $ExistingApp).Length / 1MB, 2)
    Write-Host "      Found existing AI: anythingllm\AnythingLLM.exe ($size MB)" -ForegroundColor Green
    Write-Host "      AnythingLLM already set up! Skipping download..." -ForegroundColor Green
} else {
    # Download the installer
    if (-Not (Test-Path $InstallerDest) -or (Get-Item $InstallerDest).Length -lt 10000000) {
        Write-Host "      Downloading installer..." -ForegroundColor Magenta
        curl.exe -L --ssl-no-revoke --progress-bar $AnythingLLMURL -o $InstallerDest
    }

    if (Test-Path $InstallerDest) {
        Write-Host ""
        Write-Host "  **********************************************************" -ForegroundColor Red
        Write-Host "  *  STOP! MANUAL ACTION REQUIRED!                          *" -ForegroundColor Red
        Write-Host "  **********************************************************" -ForegroundColor Red
        Write-Host ""
        Write-Host "  1. The official AnythingLLM installer will open now." -ForegroundColor Yellow
        Write-Host "  2. When it asks for 'Install Location', choose your USB!" -ForegroundColor Red
        Write-Host "     Path: $USB_Drive\anythingllm" -ForegroundColor White
        Write-Host "  3. Wait for it to finish, then close the installer." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "  Launching installer window now..." -ForegroundColor Magenta

        # Launch the installer in interactive mode (no silent flags)
        Start-Process -FilePath $InstallerDest -Wait

        if (Test-Path "$USB_Drive\anythingllm\AnythingLLM.exe") {
            Write-Host "      AnythingLLM installed successfully to USB!" -ForegroundColor Green
            # Cleanup the installer file to save space
            Remove-Item $InstallerDest -Force -ErrorAction SilentlyContinue
        } else {
            Write-Host "      WARNING: AnythingLLM.exe not found on USB." -ForegroundColor Yellow
            Write-Host "      If you installed it locally, it won't be portable!" -ForegroundColor Yellow
        }
    } else {
        Write-Host "      ERROR: AnythingLLM download failed!" -ForegroundColor Red
        $downloadErrors += "AnythingLLM"
    }
}

# =================================================================
# IMPORT ALL SELECTED MODELS INTO OLLAMA ENGINE
# =================================================================
Write-Host ""
Write-Host "Importing AI models into the Ollama engine..." -ForegroundColor Yellow

if (-Not (Test-Path "$USB_Drive\ollama\ollama.exe")) {
    Write-Host "      ERROR: Ollama not found! Cannot import models." -ForegroundColor Red
    Write-Host "      Please re-run the installer to download Ollama." -ForegroundColor Red
} else {
    $env:OLLAMA_MODELS = "$USB_Drive\ollama\data"
    New-Item -ItemType Directory -Force -Path $env:OLLAMA_MODELS | Out-Null
    Set-Location "$USB_Drive\models"

    # Check which models are already imported
    $existingModels = ""
    try {
        $existingModels = & "$USB_Drive\ollama\ollama.exe" list 2>&1 | Out-String
    } catch {}

    # Figure out which models still need importing
    $modelsToImport = @()
    foreach ($m in $SelectedModels) {
        $ggufPath = "$USB_Drive\models\$($m.File)"
        if (-Not (Test-Path $ggufPath)) {
            Write-Host "      Skipping $($m.Name) - GGUF file not found (download may have failed)" -ForegroundColor Red
            continue
        }
        if ($existingModels -match [regex]::Escape($m.Local)) {
            Write-Host "      $($m.Name) already imported! Skipping..." -ForegroundColor Green
        } else {
            $modelsToImport += $m
        }
    }

    if ($modelsToImport.Count -gt 0) {
        Write-Host "      Starting Ollama temporarily to import $($modelsToImport.Count) model(s)..." -ForegroundColor DarkGray
        $ServerProcess = $null
        try {
            $ServerProcess = Start-Process -FilePath "$USB_Drive\ollama\ollama.exe" -ArgumentList "serve" -WindowStyle Hidden -PassThru
            Start-Sleep -Seconds 5

            foreach ($m in $modelsToImport) {
                Write-Host "      Importing $($m.Name)..." -ForegroundColor Yellow
                try {
                    $null = & "$USB_Drive\ollama\ollama.exe" create $m.Local -f "Modelfile-$($m.Local)" 2>&1
                    Write-Host "      $($m.Name) imported successfully!" -ForegroundColor Green
                } catch {
                    Write-Host "      ERROR: Failed to import $($m.Name)" -ForegroundColor Red
                    $downloadErrors += "Import: $($m.Name)"
                }
            }
        } catch {
            Write-Host "      ERROR: Could not start Ollama server for import." -ForegroundColor Red
        } finally {
            if ($ServerProcess) {
                Write-Host "      Stopping temporary Ollama server..." -ForegroundColor DarkGray
                Stop-Process -Id $ServerProcess.Id -Force -ErrorAction SilentlyContinue
            }
        }
    } else {
        Write-Host "      All models already imported!" -ForegroundColor Green
    }
}

# =================================================================
# AUTO-CONFIGURE ANYTHINGLLM TO USE EXTERNAL OLLAMA
# =================================================================
Write-Host ""
Write-Host "Configuring AnythingLLM to use your models..." -ForegroundColor Yellow

$storageDir = "$USB_Drive\anythingllm_data\storage"
New-Item -ItemType Directory -Force -Path $storageDir | Out-Null

$firstModelLocal = $SelectedModels[0].Local
$envFilePath = "$storageDir\.env"

# Build the .env content for AnythingLLM
$envContent = @"
LLM_PROVIDER=ollama
OLLAMA_BASE_PATH=http://127.0.0.1:11434
OLLAMA_MODEL_PREF=$firstModelLocal
OLLAMA_MODEL_TOKEN_LIMIT=4096
EMBEDDING_ENGINE=native
VECTOR_DB=lancedb
"@

# Only write if no existing .env (don't overwrite user's custom settings)
if (-Not (Test-Path $envFilePath)) {
    Set-Content -Path $envFilePath -Value $envContent -Force -Encoding UTF8
    Write-Host "      AnythingLLM configured to use: $firstModelLocal" -ForegroundColor Green
} else {
    # Update just the model preference if .env already exists
    $existing = Get-Content $envFilePath -Raw
    if ($existing -match 'LLM_PROVIDER=ollama') {
        Write-Host "      AnythingLLM already configured for Ollama." -ForegroundColor Green
    } else {
        # Overwrite with correct config (user was using built-in ollama)
        Set-Content -Path $envFilePath -Value $envContent -Force -Encoding UTF8
        Write-Host "      AnythingLLM reconfigured to use external Ollama." -ForegroundColor Green
    }
}

Write-Host "      Default model: $firstModelLocal" -ForegroundColor DarkGray

# =================================================================
# FINAL SUMMARY
# =================================================================
Write-Host ""
Write-Host "==========================================================" -ForegroundColor Cyan

if ($downloadErrors.Count -gt 0) {
    Write-Host "   SETUP COMPLETE (with some errors)                      " -ForegroundColor Yellow
    Write-Host "==========================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  The following had issues:" -ForegroundColor Red
    foreach ($err in $downloadErrors) {
        Write-Host "    ! $err" -ForegroundColor Red
    }
    Write-Host ""
    Write-Host "  You can re-run install.bat to retry failed downloads." -ForegroundColor Yellow
} else {
    Write-Host "   SETUP COMPLETE! YOUR PORTABLE AI IS READY!             " -ForegroundColor Green
    Write-Host "==========================================================" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "  Installed models:" -ForegroundColor White
foreach ($m in $SelectedModels) {
    if ($m.Label -eq "CUSTOM") {
        $tag = "[CUSTOM]"
        $tagColor = "Green"
    } else {
        $tag = "[$($m.Label)]"
        $tagColor = "DarkCyan"
    }
    Write-Host "    - $($m.Name) " -ForegroundColor Gray -NoNewline
    Write-Host $tag -ForegroundColor $tagColor
}

Write-Host ""
Write-Host "  To start your AI: Double-click  start-windows.bat" -ForegroundColor White
Write-Host "  On a Mac:         Double-click  start-mac.command" -ForegroundColor White
Write-Host ""
Write-Host "  TIP: In AnythingLLM, go to Settings > LLM to switch" -ForegroundColor DarkGray
Write-Host "  between your installed models." -ForegroundColor DarkGray
Write-Host ""
Write-Host "Press any key to close this installer..." -ForegroundColor Yellow
$Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown") | Out-Null
