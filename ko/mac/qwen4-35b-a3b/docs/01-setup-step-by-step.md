# 01. 단계별 Mac 설정 (복사해서 붙여넣기)

초기 상태의 Mac에서 시작해 동작하는 Qwen4-35B-A3B 서버와 코딩 에이전트를 만들기까지, 모든 코드 블록은 그대로 터미널에 붙여넣도록 작성되었습니다.

- **Checked:** 12/17.

## 시작하기 전에

- **시간:** 작업 자체는 약 15분, 여기에 약 37GB 다운로드가 더해집니다(모델, PLE 테이블, 비전 프로젝터, 드래프트. Splash [server docs](https://github.com/incoai/splash/blob/main/docs/server.md) 기준).
- **더 짧은 버전:** [README의 빠른 시작](../README.md#빠른-시작)을 참고하세요. 이 페이지는 모든 단계를 다룹니다.
- **엔진:** 이 페이지는 [Splash](https://github.com/incoai/splash) 1.8.2 이상, M3 이상 Mac, macOS 26.4 이상을 기준으로 합니다.
  - 이 모델(`unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M`)을 위한 완성된 플랜을 바로 제공합니다. Splash 문서는 이를 24GB 이상 Mac에 데스크톱 앱이 권장하는 모델이라고 소개합니다 ([performance.md](https://github.com/incoai/splash/blob/main/docs/performance.md)).
  - 메모리에 들어가지 않는 부분(라우팅된 experts, 11.5GB 짜리 레이어별 임베딩 테이블(PLE), 오래된 KV 캐시)을 SSD에서 스트리밍하므로, `--max-memory` 설정 하나만으로 24GB부터 128GB까지의 Mac에 맞출 수 있습니다.
  - OpenAI 및 Anthropic 호환 API, 채팅 페이지, 그리고 Claude Code, Codex, OpenCode, Hermes, pi를 위한 원커맨드 런처를 제공합니다 ([Splash README](https://github.com/incoai/splash)).
  - 다른 엔진 대신 Splash를 쓰는 이유: 소스 영상의 정면 비교 ([06, 엔진 벤치마크](06-references.md#엔진-벤치마크-500))와 [README, 어떤 엔진](../README.md#어떤-엔진을-사용할까).
- **M1 또는 M2 Mac, 혹은 26.4보다 낮은 macOS:** Splash는 동작하지 않습니다. 5~7단계 대신 [03, llama.cpp](03-alternatives.md#llamacpp)를 사용하세요. 다른 엔진과 그 속도: [03, 한눈에 보는 속도](03-alternatives.md#속도-한눈에-보기).
- **본인 Mac에서의 속도**는 메모리 대역폭과 모델이 `--max-memory`에 얼마나 들어가는지에 따라 달라집니다.
  - Splash의 [performance 페이지](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs)는 24GB Mac에서 디코드가 36GB 이상 Mac보다 느리다고 설명합니다. experts와 11.5GB PLE 테이블이 SSD에서 스트리밍되기 때문이며, Splash는 아직 24GB Mac에서 이를 측정하지 않았습니다.
  - 메모리 용량별 예상 속도: [02. Mac 메모리 용량별 설정 (24GB~128GB)](02-tiers-32-48-64-128.md). 칩별: [05. 어떤 Mac을 고를까](05-hardware.md).
  - 직접 측정하기: [10단계](#10단계-벤치마크-선택-사항).
- **일반적인 Mac 설정** (엔진 버전, 메모리, 저장소, 프라이버시): [Mac 모범 사례](mac-best-practices.md).

## 0단계: Mac 확인하기

Apple 메뉴 > 이 Mac에 관하여에서 칩, 메모리, macOS 버전을 확인할 수 있습니다. 또는 다음을 붙여넣으세요.

Mac 기본 셸인 zsh에서는 터미널 탭마다 먼저 `setopt interactivecomments`를 실행하세요. 그러지 않으면 `#` 주석이 붙은 명령을 붙여 넣었을 때 오류가 납니다.

```bash
sysctl -n machdep.cpu.brand_string                      # chip, e.g. Apple M4 Pro
echo "$(( $(sysctl -n hw.memsize) / 1073741824 ))GB RAM"
sw_vers -productVersion                                 # macOS version
df -h ~ | tail -1                                       # free disk (Avail column)
```

| Check | Need |
|---|---|
| Chip | Apple M3 이상 (M1/M2: [03, llama.cpp](03-alternatives.md#llamacpp)) |
| macOS | 26.4 이상 |
| Memory | 24GB 최소, 32GB 이상 권장 |
| Free disk | 모든 티어에서 약 70GB (파일 37GB에 SSD 캐시 최대 32 GiB를 더한 값); [4단계](#4단계-preflight-확인-실행하기)에서 확인 |

- 32 GiB는 Splash의 자동 SSD 캐시 ([`--max-cache-disk`](#선택적-플래그))의 상한선입니다.

## 1단계: 터미널 열기

- Cmd+Space를 누르고 `Terminal`을 입력한 뒤 Return을 누릅니다.
- 터미널 탭 두 개를 사용합니다. 하나는 서버를 실행하고, 다른 하나는 나머지 작업을 수행합니다. Cmd+T로 새 탭을 엽니다.

## 2단계: Homebrew 설치하기

`brew --version`이 이미 동작한다면 이 단계는 건너뛰세요.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

- Mac 비밀번호를 요구하며, Apple Command Line Tools(여기에 `git`이 포함됩니다)를 함께 설치할 수 있습니다.
- 설치가 끝나면 "Next steps"라는 안내와 함께 아래와 같은 줄이 출력됩니다 (출력 내용이 다르면 실제로 출력된 내용을 복사하세요).

```bash
echo >> ~/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> ~/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
brew --version
```

## 3단계: 이 가이드 받기

이 가이드의 `scripts/`, `configs/hermes-config.yaml`, `docs/` 폴더를 `qwen4-35b-a3b`라는 이름의 로컬 디렉터리에 내려받으세요. 그다음:

```bash
cd qwen4-35b-a3b
chmod +x scripts/*.sh
```

이후의 모든 명령은 이 폴더에서 실행합니다. 새 터미널 탭에서는 먼저 `cd` 줄을 다시 실행하세요.

## 4단계: preflight 확인 실행하기

```bash
scripts/preflight.sh
```

32GB Mac에서의 출력 예시:

```text
Chip:            Apple M4
RAM:             32GB
macOS:           26.4
Free disk:       180GB (need about 70GB: model + PLE table + SSD KV cache)
GPU wired limit: 0 MB (0 = macOS default)
Tier:            32GB
Splash supported: true (needs M3+ and macOS 26.4+; else see docs/03-alternatives.md)
Recommended:     quant=UD-Q4_K_M  --max-memory 24G  --max-context 200K
Launch:          scripts/splash_start.sh 32
Status:          ok
```

- `Status: ok`: 다음으로 진행하세요.
- `Status: low_disk`와 디스크 관련 `WARNING`: 먼저 공간을 확보하세요 (휴지통 비우기, 큰 파일 이동). 그런 다음 다시 실행하세요.
- `Splash supported: false` (`Status: splash_unsupported`): 5~7단계 대신 [03, llama.cpp](03-alternatives.md#llamacpp)를 따르세요.
- 각 티어의 설정이 의미하는 것: [02, 티어 선택하기](02-tiers-32-48-64-128.md#티어-선택).

## 5단계: Splash 1.8.2 설치하기

```bash
brew install incoai/tap/splash
splash --version                   # should print 1.8.2 or newer
```

이미 설치되어 있다면: `brew update && brew upgrade splash`. 각 엔진의 현재 버전: [Mac 모범 사례, 엔진 버전](mac-best-practices.md#엔진-버전).

### 1.8.2를 쓰는 이유

상태는 12/17 기준이며, 각 이슈의 최신 상태는 [04, 알려진 이슈와 상태](04-troubleshooting.md#알려진-이슈와-상태)에 있습니다.

- **1.8.0 (12/8)** 버전에서 4비트 KV 포맷 `--kv-format nvfp4`가 추가되어 같은 메모리에 71% 더 많은 컨텍스트를 담을 수 있게 되었습니다.
  - Qwen4에서는 긴 에이전트 세션(150k~426k 토큰)에서 루프가 발생합니다: [incoai/splash#1127](https://github.com/incoai/splash/issues/1127).
  - **`--kv-format nvfp4`는 절대 추가하지 마세요.** 기본값인 INT8로 충분합니다.
- **1.8.1**은 200k 토큰을 넘어가면 디코드 속도가 절반으로 떨어졌습니다: [incoai/splash#1225](https://github.com/incoai/splash/issues/1225).
- **1.7.8부터 1.8.2까지:** 도구를 많이 쓰는 긴 에이전트 대화에서 effort를 `high`로 두면, 모델이 답변 안에 계획 수립용 상투어구("I need to investigate this further. Let me check the details.")를 적어 넣을 수 있습니다: [incoai/splash#1300](https://github.com/incoai/splash/issues/1300), 12/17에 등록된 이슈입니다. 등록자는 이를 Splash 버전이 아니라 모델 탓으로 보고 있습니다.
- 소스 영상은 1.7.7에 머물러 있으며 업데이트를 막아 둡니다. 똑같이 하려면: [04, 1.7.7로 되돌리기](04-troubleshooting.md#177로-돌아가기).

## 6단계: 서버 시작하기

터미널 탭 1에서 실행하세요.

```bash
scripts/splash_start.sh
```

- 메모리 용량을 감지해 해당 티어의 `--max-memory`와 `--max-context` ([02, 티어 선택하기](02-tiers-32-48-64-128.md#티어-선택))로 Splash를 시작하고, [아래의 플래그들](#시작-스크립트가-설정하는-플래그)도 함께 설정합니다.
- **첫 실행:** 약 37GB를 Hugging Face 캐시(`~/.cache/huggingface/hub`)에 다운로드합니다. 이후 실행에서는 이를 재사용합니다.
  - 모델을 외장 디스크에 두려면 먼저 `HF_HUB_CACHE`를 설정하세요: [Mac 모범 사례, 외장 디스크에 모델 파일 저장하기](mac-best-practices.md#외장-디스크에-모델-파일-저장하기).
- `Ready`가 출력될 때까지 기다리세요. **이 탭은 열어 두세요.** 탭을 닫거나 Ctrl+C를 누르면 서버가 멈춥니다.
- **다른 앱(브라우저, IDE, Docker)이 열려 있다면?** 한도를 2G 낮추세요. 예를 들어 32GB에서는: `MAX_MEMORY=22G scripts/splash_start.sh`.
- **재정의:** 환경 변수 `MAX_MEMORY`, `MAX_CONTEXT`, `PORT`(기본값 8000), `EFFORT`(기본값 `low`), 또는 스크립트 뒤에 추가 플래그, 예: `scripts/splash_start.sh --offline`.

### 추론 강도 (Reasoning effort)

- 이 스크립트는 OpenAI Chat 및 Responses 클라이언트(Codex CLI, OpenCode, Hermes, pi, 직접 작성한 코드)를 위해 `low`로 설정합니다. Claude Code는 영향을 받지 않습니다. 매 요청마다 자체 thinking 설정을 보내기 때문입니다 ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).
- **`low`에서 계속 실패하거나 재시도하는 에이전트:** `EFFORT=high scripts/splash_start.sh`로 다시 시작하세요(high가 모델 자체의 기본값입니다).
  - Qwen의 [모델 카드](https://huggingface.co/Qwen/Qwen4-35B-A3B)는 멀티턴 에이전트 작업에서 effort를 낮추는 것이 "항상 전체 작업 완료 시간을 줄여주지는 않는다"고 경고합니다. 실패나 재시도가 늘어날 수 있기 때문입니다.
  - `high`에서는 도구를 많이 쓰는 긴 대화에서 [#1300](https://github.com/incoai/splash/issues/1300)의 상투어구를 눈여겨보세요.
- **루프가 발생하는 에이전트:** `low`를 유지하세요 ([04, 루프](04-troubleshooting.md#루프)). 소스 영상은 더 높은 effort에서 루프를 보였습니다.
- Qwen4는 `off`, `low`, `high`, `xhigh`를 받습니다. Splash는 `minimal`을 low로, `medium`을 high로, `max`를 xhigh로 매핑합니다 ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).

## 시작 스크립트가 설정하는 플래그

| Flag | Why |
|---|---|
| `--model unsloth/Qwen4-35B-A3B-GGUF:UD-Q4_K_M` | Unsloth의 4비트 파일: Unsloth 정확도 테스트에서 94.4%, BF16은 95.3% ([Unsloth](https://unsloth.ai/docs/models/qwen4)) |
| `--max-memory` | 핵심 설정: Splash의 메모리 사용량을 제한하고, 나머지는 SSD에서 스트리밍합니다 |
| `--max-context` | 서버가 허용하는 최대 대화 길이. Qwen4는 네이티브로 1M을 지원합니다 ([model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)) |
| `--default-reasoning-effort low` | [추론 강도 (Reasoning effort)](#추론-강도-reasoning-effort) 참조 |
| `--idle-release off` | 모델을 계속 로드된 상태로 유지합니다. Splash의 기본값은 유휴 10분 후 해제입니다 |
| `--sampling-default` temperature 1.0, top_p 0.95, top_k 20 | Qwen의 thinking 모드 샘플링 값 ([model card](https://huggingface.co/Qwen/Qwen4-35B-A3B)) |
| `--kv-format` (설정 안 함) | 기본값인 INT8을 유지합니다. [1.8.2를 쓰는 이유](#182를-쓰는-이유) 참조 |

- **Sampling, 두 모드 모두** (Qwen 모델 카드 기준):
  - Thinking (기본값): temperature 1.0, top_p 0.95, top_k 20, min_p 0, presence_penalty 0.
  - Thinking off: temperature 0.7, top_p 0.8, top_k 20, presence_penalty 1.5. 스크립트의 기본값은 thinking 모드용이므로, 이 값들은 요청마다 직접 보내세요.
  - 모델 카드는 presence_penalty가 높으면 언어가 섞일 수 있다고 경고합니다.
- **`--max-memory`가 중요한 이유:** 한도가 없으면 소스 영상의 64GB Mac이 759k 토큰 입력에서 39.3GiB까지 올라갔지만, `34G`로 설정하자 문제가 없었습니다 ([06, 발표자의 실행 스크립트](06-references.md#발표자의-실행-스크립트-1128)). 각 예산에서 무엇이 들어가는지: [02](02-tiers-32-48-64-128.md#티어-선택).
- **드래프트 모델(DFlash2):** 자동으로 다운로드되고 실행됩니다. 여러 토큰을 미리 추측하면 메인 모델이 한 번에 검증해 디코딩 속도를 높입니다. 따로 설정할 것은 없습니다. 도구 호출이 이상하게 동작하면 [04, 도구 호출 실패](04-troubleshooting.md#도구-호출-실패)를 참고하세요.
- **에이전트 작업에는 4비트를 유지하세요.** 긴 코딩 에이전트 작업에서, 소스 영상의 2비트 점수는 무너졌지만 짧은 벤치마크로는 이 차이가 드러나지 않았습니다 ([06, 양자화 정확도](06-references.md#양자화-정확도-812)).

## 선택적 플래그

스크립트 뒤에 추가하세요. 예: `scripts/splash_start.sh --verify-rows all` (Splash 1.8.2 [server docs](https://github.com/incoai/splash/blob/main/docs/server.md)).

| Flag | What it does |
|---|---|
| `--max-concurrent-requests N` | 동시에 처리할 요청 수: 기본값 4, 범위 1~8. 이용자가 본인뿐이라면 1을 사용하세요 |
| `--verify-rows all` | greedy 또는 seed를 지정한 요청이 혼자 실행되고, 캐시 상태가 같으며, 메모리가 충분할 때 재현 가능하게 만듭니다. 기본값인 `auto`는 더 빠르지만 재현되지 않습니다 |
| `--ple-memory off` | 11.5GB 전체 PLE 테이블을 메모리에 로드합니다. 기본값인 `auto`는 row cache를 통해 스트리밍합니다. 여유 메모리 11.5GB가 있을 때만 `off`를 사용하세요 |
| `--max-cache-disk <size>` | 캐시용 SSD 공간. 기본값: 하한값(10 GiB, 또는 200 GiB 미만 볼륨에서는 5%)을 넘는 여유 공간의 4분의 1, 최대 32 GiB. `0`으로 끌 수 있습니다 |

## 7단계: 스모크 테스트

터미널 탭 2에서 실행하세요.

```bash
cd ~/qwen4-35b-a3b
WAIT=3600 scripts/smoke_test.sh
```

- 서버를 기다린 뒤(최초 다운로드의 경우 최대 한 시간), 짧은 응답을 요청하고 마지막 줄에 `PASS`를 출력합니다.
- 브라우저에서 http://127.0.0.1:8000 을 열면 Splash 내장 채팅 페이지를 볼 수 있습니다.
- 응답하는 동안 활성 상태 보기(Activity Monitor) > 메모리를 열어 두세요. Memory Pressure는 초록색을 유지해야 합니다.
  - 노란색이나 빨간색이면: 서버를 멈추고 `MAX_MEMORY`를 2~4G 낮춰 다시 시작하세요 ([04, 메모리 압박](04-troubleshooting.md#메모리-압박)).

## 8단계: 에이전트와 앱 연결하기

### 코딩 에이전트

먼저 에이전트를 설치한 뒤, 서버가 탭 1에서 실행 중인 동안 탭 2에서 해당 에이전트의 `splash` 런처를 실행하세요.

| Agent | Install, then launch |
|---|---|
| Claude Code | `curl -fsSL https://claude.ai/install.sh \| bash`, 이후 `splash claude` |
| Codex CLI | `brew install --cask codex`, 이후 `splash codex` |
| OpenCode | `curl -fsSL https://opencode.ai/install \| bash`, 이후 `splash opencode` |
| Hermes | `curl -fsSL https://hermes-agent.nousresearch.com/install.sh \| bash` ([Hermes agent](https://github.com/NousResearch/hermes-agent)), 이후 `splash hermes` |
| pi | `curl -fsSL https://pi.dev/install.sh \| sh` ([pi](https://github.com/earendil-works/pi), Node 22.19+ 필요: 먼저 `brew install node`), 이후 `splash pi` |

- 런처는 에이전트가 로컬 서버를 바라보도록 설정해 줍니다. 그 외에 설정할 것은 없습니다. 인자는 그대로 전달됩니다. 예: `splash codex resume --last`.
- `splash claude`는 Claude Code를 기본 권한 모드로 시작합니다. 자동 모드를 쓰려면 `--permission-mode auto`를 추가하세요 (Claude Code 2.1.278 이상, Splash [server docs](https://github.com/incoai/splash/blob/main/docs/server.md) 기준).
- **컨텍스트:** 코딩 에이전트는 약 100K 토큰의 컨텍스트가 필요합니다 ([Splash performance docs](https://github.com/incoai/splash/blob/main/docs/performance.md#smaller-ggufs-on-24-gb-macs): Claude Code 자체 프롬프트만 약 33K). 모든 티어가 최소 128K를 제공합니다.
  - 에이전트의 컨텍스트 길이를 해당 티어의 `--max-context`에 맞추세요. `splash` 런처가 자동으로 처리합니다.
- **답변 길이** ([server docs](https://github.com/incoai/splash/blob/main/docs/server.md)):
  - `splash opencode`와 `splash pi`는 답변 하나당 32K 토큰으로 상한을 둡니다.
  - Hermes 2026.9.7 이후 버전은 이 상한을 무시하며, Codex와 마찬가지로 한도를 서버에 맡깁니다 ([Hermes releases](https://github.com/NousResearch/hermes-agent/releases)).
  - Claude Code는 `CLAUDE_CODE_MAX_OUTPUT_TOKENS`에서 상한을 가져옵니다.
- Claude Code를 llama.cpp나 다른 서버와 함께 쓰려면: [Mac 모범 사례, Claude Code를 로컬 서버에 연결하기](mac-best-practices.md#claude-code를-로컬-서버에-연결하기).

### Hermes 압축

`splash hermes`는 프로필을 `~/.hermes/profiles/splash/config.yaml`에 작성하고 컨텍스트 길이도 대신 설정해 줍니다. 한 번 실행한 뒤, 컨텍스트가 가득 차기 전에 Hermes가 요약하도록 아래 compression 블록을 추가하세요. 24GB~48GB Mac에서는 붙여넣기 전에 `0.8`을 `0.5`로 바꾸세요:

```bash
cat >> ~/.hermes/profiles/splash/config.yaml <<'YAML'
compression:
  threshold: 0.8
YAML
```

- **64GB와 128GB:** `0.8`은 800k 토큰에서 요약하며, 소스 영상의 64GB Mac에서 메모리 내 KV 한도인 약 850k 토큰 이전입니다 ([06, Hermes 설정](06-references.md#hermes-설정-1615)).
- **24GB부터 48GB까지:** `0.5` (추정치, 이 가이드).
- 각 티어의 컨텍스트 길이를 포함한 전체 수동 설정: [configs/hermes-config.yaml](../configs/hermes-config.yaml).

### 그 외 OpenAI 호환 도구

- Base URL: `http://127.0.0.1:8000/v1`
- API key: 아무 문자열이나 가능합니다. `SPLASH_API_KEY`를 설정하지 않는 한 Splash는 키를 요구하지 않습니다 ([Mac 모범 사례, 프라이버시와 인증](mac-best-practices.md#프라이버시와-인증)).
- Model: `curl -s http://127.0.0.1:8000/v1/models`로 얻은 id.
- **모든 요청의 시작 부분을 동일하게 유지하세요** (시스템 프롬프트, 도구 목록, 그다음 대화).
  - Splash는 시작 부분이 정확히 일치할 때만 이전 요청의 작업을 재사용합니다.
  - 이 캐시를 공유하려는 요청끼리는 같은 `cache_salt`도 필요합니다 ([API docs](https://github.com/incoai/splash/blob/main/docs/api.md)).
- **Strict tools:** `"strict": true`로 표시된 도구는 Splash가 인자를 JSON 스키마에 맞춰 강제합니다(필드는 스키마 순서대로, 모든 필드가 필수). 도구 호출이 깨진 형태로 돌아올 때 사용하세요.
- **Thinking off:** [플래그 설명](#시작-스크립트가-설정하는-플래그)의 thinking-off 샘플링과 함께 `reasoning_effort: "off"`를 보내세요.

### 직접 코드에서 사용하기 (Python)

macOS에 기본 설치된 Python(3.9)은 현재 `openai` 패키지를 쓰기에는 너무 오래되었습니다. `openai` 패키지는 3.10 이상이 필요하므로 ([PyPI](https://pypi.org/project/openai/)), Homebrew의 Python을 사용하세요.

```bash
brew install python
"$(brew --prefix)/bin/python3" -m venv ~/qwen4-venv
~/qwen4-venv/bin/pip install openai
cat > ~/qwen4_hello.py <<'EOF'
from openai import OpenAI

client = OpenAI(base_url="http://127.0.0.1:8000/v1", api_key="local")
model = client.models.list().data[0].id
reply = client.chat.completions.create(
    model=model,
    messages=[{"role": "user", "content": "Explain MoE models in two sentences."}],
)
print(reply.choices[0].message.content)
EOF
~/qwen4-venv/bin/python ~/qwen4_hello.py
```

- thinking 없이 더 빠른 답을 받으려면: `create(...)`에 `reasoning_effort="off"`를 추가하세요.

### 한국어 또는 다른 언어로 된 답변

한국어(또는 다른 비영어) 답변에 한자가 섞여 들어갈 수 있습니다. 가벼운 조치부터 순서대로: [04, 답변에 한자가 섞이는 경우](04-troubleshooting.md#답변에-한자가-섞여-나오는-경우).

## 9단계: 일상 사용

- **시작:** 탭 1, `cd ~/qwen4-35b-a3b && scripts/splash_start.sh`.
  - 네트워크가 없거나 업데이트 확인을 건너뛰려면: `scripts/splash_start.sh --offline` (Hugging Face에 묻지 않고 설치된 모델로 시작합니다).
- **중지:** 탭 1에서 Ctrl+C.
- **배터리 사용 시:** 저전력 모드(Low Power Mode)에서도 잘 동작합니다. 커뮤니티 테스트(64GB M5 Pro, Splash 1.7.6, `UD-Q4_K_M`)는 평균 약 5W에서 58.9 tok/s를 측정했습니다 ([wccftech, 12/9](https://wccftech.com/apple-silicon-low-power-mode-m5-pro-draws-5w-qwen4-35b-a3b-60-toks/)).
- **절전:** Splash는 요청이 실행 중일 때만 Mac을 깨어 있게 합니다.
  - 요청 사이의 유휴 절전까지 막으려면: `caffeinate -i scripts/splash_start.sh`.
  - 덮개를 닫으면 여전히 Mac이 절전 모드로 들어갑니다.
- **Splash 업데이트:** `brew update && brew upgrade splash`. 버전을 바꾸기 전에 [04, 알려진 이슈와 상태](04-troubleshooting.md#알려진-이슈와-상태)를 확인하세요.
- **모델 업데이트:** 온라인으로 시작하면 Hugging Face를 확인해 새 모델 커밋에서 변경된 파일만 다운로드합니다. `--offline`은 이를 건너뜁니다.
- **단일 이용자 API 서버** (소스 영상의 설정): 한 번에 한 요청만, 채팅 페이지 없이, 시작 시 네트워크 없이:

```bash
scripts/splash_start.sh --offline --max-concurrent-requests 1 --no-webui
```

## 10단계: 벤치마크 (선택 사항)

Splash는 모든 OpenAI 호환 서버를 동일한 방식으로 측정하는 클라이언트 측 벤치마크 `speed.py`를 제공합니다 ([validate.md](https://github.com/incoai/splash/blob/main/docs/validate.md#speed-against-other-engines)). 서버가 실행 중인 상태에서 이 폴더에서:

```bash
git clone --depth 1 https://github.com/incoai/splash ~/splash-src
scripts/run_bench.sh my-mac --concurrency 1,4
```

- 결과는 `benchmarks/results/`에 저장됩니다.
- 스크립트가 유휴 상태인 Mac을 어떻게 확인하는지, 다른 엔진은 어떻게 실행하는지, 비교할 이 저장소 자체의 수치는: [benchmarks, 직접 실행하기](../benchmarks/README.md#5-본인-환경에서-실행하기).

## 11단계: 제거하기

```bash
brew uninstall splash
brew untap incoai/tap               # optional
ls ~/.cache/huggingface/hub          # model and draft folders, models--...
```

그다음 Finder에서 아래 항목을 휴지통으로 이동하세요 (Cmd+Shift+G로 경로 열기):

- `~/.cache/huggingface/hub` (또는 설정한 `HF_HUB_CACHE`) 안에서:
  - `models--unsloth--Qwen4-35B-A3B-GGUF`.
  - 드래프트인 `models--incoai--Qwen4-35B-A3B-DFlash2`. 오래된 설치에는 `models--RadixArk--Qwen4-35B-A3B-Dflash2`도 있을 수 있습니다.
- `~/Library/Application Support/Splash` (설치된 모델 링크, 런타임 파일, thinking key).
- 있는 경우 `~/Library/Caches/Splash`.
- 런처가 작성한 에이전트 설정: `~/.hermes/profiles/splash`, 그리고 `~/.pi/agent/models.json`의 `splash` 제공자 항목.
- 스크립트를 저장한 폴더, 그리고 만들었다면 `~/qwen4-venv`, `~/qwen4_hello.py`, `~/splash-src`.

어느 단계에서든 문제가 생겼다면: [04. 문제 해결](04-troubleshooting.md).

---

- **이전:** [Mac에서 Qwen4-35B-A3B 실행하기 (24GB~128GB)](../README.md)
- **다음:** [02. Mac 메모리 용량별 설정 (24GB~128GB)](02-tiers-32-48-64-128.md)
