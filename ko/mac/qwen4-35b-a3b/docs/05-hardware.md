# 05. 어떤 Mac을 고를까

Qwen4-35B-A3B용 Mac을 고르는 모든 사람을 위해: Mac 칩과 메모리 용량별 공개 속도 수치를 차트 세 개로 정리했습니다.

- **Checked:** 12/17.

- **대략적으로만 비교하세요.** 출처마다 엔진, 양자화, 드래프트, 프롬프트가 다릅니다. 모든 수치에 출처와 라벨(공식, 커뮤니티, 이 저장소, 추정치; 소스 영상과 Unsloth 수치는 각각 커뮤니티(소스 영상), 공식(Unsloth)으로 표기)을 달았습니다.
- 이미 가지고 있는 Mac의 설정: [02, 티어 선택](02-tiers-32-48-64-128.md#티어-선택).
- 이 저장소 자체의 측정값과 원본 파일: [벤치마크](../benchmarks/README.md).

## 한눈에 고르기

| 목적 | Mac |
|---|---|
| 이 모델에서 측정된 최고 속도 | M5 Ultra가 달린 Mac Studio (커뮤니티, 378 tok/s, [차트 1](#1-디코드-속도)), 그다음은 M5 Max가 달린 Mac, 64GB 이상 |
| Max 칩 없이도 빠른 속도 | M5 Pro가 달린 Mac, 48GB 또는 64GB |
| Splash를 실행할 수 있는 최소 사양 | M3 이상 칩, macOS 26.4 이상, 24GB Mac (느림: 모델이 SSD에서 스트리밍됨) ([Splash README](https://github.com/incoai/splash)) |
| Splash에는 피할 것 | M1과 M2 Mac: Splash는 M3 이상이 필요 |

- **메모리:** 128GB Mac은 64GB Mac에 들어가지 않는 모델도 담을 수 있습니다.
- **여기서 Splash가 중요한 이유:** Splash는 Mac에서만 실행됩니다. Mac에서의 엔진 선택: [03, 대체 엔진](03-alternatives.md).

## 1. 디코드 속도

![Qwen4-35B-A3B 디코드 속도, 요청 한 개](images/hardware-decode.svg)

막대 끝의 옅은 부분은 범위의 상단을 나타냅니다. 위에서 아래 순서로 출처입니다.

| 행 | 출처 |
|---|---|
| Mac Studio M5 Ultra 96GB, Splash 1.8.1, UD-Q4_K_M + DFlash2, 378 | 커뮤니티, [libre-software.net](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/) (12/17 갱신); UD-Q6_K_XL에서 348, 950K 토큰 프롬프트에서 약 310; Splash 1.8.2도 같은 속도로 보고됨 |
| M5 Max 64GB, Splash 1.7.7, 270~278 | 커뮤니티(소스 영상) ([06, 엔진 벤치마크](06-references.md#엔진-벤치마크-500)) |
| M5 Pro 64GB, Splash 1.8.2, 201.1~218.1 | 이 저장소 ([벤치마크, Mac](../benchmarks/README.md#3-mac-m5-pro-64gb-splash-182), 12/16) |
| M5 Max 64GB, Splash, 33K 컨텍스트, 176~207 | 커뮤니티(소스 영상) ([06, 32GB Mac mini](06-references.md#32gb-mac-mini-1715)); 24GB 예산에서는 96~108 |
| Mac Studio M5 Ultra 96GB, llama.cpp b13044, UD-Q4_K_M + MTP 깊이 4, 162 | 커뮤니티, 같은 [libre-software.net](https://libre-software.net/ai/qwen4-35b-a3b-mac-studio-m5-ultra/) 페이지 |
| M5 Pro 48GB, Splash 1.8.0, 150.6 | 커뮤니티 ([incoai/splash#1142](https://github.com/incoai/splash/issues/1142), 12/9) |
| M5 Max 128GB, llama.cpp + MTP, 118.5 | 공식(Unsloth), [Qwen4 가이드](https://unsloth.ai/docs/models/qwen4); 드래프트 없이 91.2 |
| Mac mini M5 Pro 24GB, llama.cpp, 42~51 | 커뮤니티, [Mind The Prompt 영상](https://www.youtube.com/watch?v=W0iki1ipepQ) (12/7) |
| M5 24GB, UD-IQ2_M + MTP, 약 40 | 커뮤니티, [Unsloth GGUF 토론 #30](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/discussions/30) (12/5) |

## 2. 메모리 대역폭

![메모리 대역폭](images/hardware-bandwidth.svg)

디코드 속도는 대체로 메모리 대역폭에 비례합니다. 그래서 RAM 용량만큼 Pro나 Max 칩 여부가 중요합니다.

| 칩 | 출처 |
|---|---|
| Mac: M4 Pro 273, M5 Pro 307, M4/M5 Max 약 410~610GB/s | 공식, Apple ([M4 Pro](https://support.apple.com/en-us/121553), [M5 Pro/Max](https://support.apple.com/en-us/126318)) |

## 3. Mac 메모리 용량별 컨텍스트

![Mac 티어: 이 가이드의 최대 컨텍스트](images/hardware-context.svg)

- 이것은 이 가이드의 시작 설정입니다 (`scripts/preflight.sh`). 티어별 표, 속도, 주의사항: [02, 티어 선택](02-tiers-32-48-64-128.md#티어-선택).
- 메모리가 클수록 주로 컨텍스트와 여유가 늘어납니다. 64GB와 128GB 모두 1M 토큰에 도달합니다.

## 차트 갱신

차트는 `images/make_charts.py`로 생성됩니다. 이 페이지의 수치가 바뀌면 다음을 하세요:

- 해당 스크립트의 데이터를 고치세요.
- `images/`에서 `python3 make_charts.py`를 실행하세요.
- 위 표와 [벤치마크](../benchmarks/README.md)의 해당 행을 세 언어 모두에서 갱신하세요.

---

- **이전:** [04. 문제 해결](04-troubleshooting.md)
- **다음:** [벤치마크: Qwen4-35B-A3B](../benchmarks/README.md)
