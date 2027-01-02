[🏠 홈](../README.md) · [◀ 내 도구에서 로컬 모델(local model) 사용하기](14-local-tools.md) · [개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요? ▶](16-privacy.md)

# 📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기

Qwen4-35B-A3B 모델을 128GB급 미니 워크스테이션 두 종류, 즉 NVIDIA GB10 박스(DGX Spark, RTX Spark, ASUS Ascent GX10 같은 파트너 제품)나 AMD Ryzen AI Max+ 395 미니 PC에서 돌려본 내용입니다. 공개된 수치와 직접 측정한 값을 함께 담았습니다. RTX 5090 데스크톱 카드는 참고용으로만 실었고, Mac 수치, 메모리 단계, 설정 단계는 Mac 페이지의 [Mac에서 Qwen4-35B-A3B 돌리기](13-local-mac.md#8-mac에서-qwen4-35b-a3b) 섹션에 있습니다.

> 🧭 [내 컴퓨터에서 모델 실행하기(run models on your own computer)](10-run-locally.md)의 일부입니다. 같은 섹션: [NVIDIA](11-local-nvidia.md) · [AMD](12-local-amd.md) · [Mac](13-local-mac.md) · [내 도구 연결하기](14-local-tools.md) · [Qwen4 속도: AMD vs NVIDIA 미니](15-qwen4-on-pcs.md)

12/27/26 확인.

> ⚠️ **Qwen4-Max와 혼동하지 마세요.** 이 페이지는 무료이고 오픈 웨이트(open weights)이며 내 컴퓨터에서 실행 가능한 Qwen4-35B-A3B를 다룹니다. "Qwen4-Max"(또는 "Qwen4 Max")는 이름은 비슷하지만 별개의, 클로즈드 웨이트(closed weight)인 유료 호스팅형 알리바바 모델입니다. 알리바바는 Qwen4-Max의 2주짜리 프리뷰를 공개했고(11/11/26~11/25/26: 100만 토큰 컨텍스트, 최대 393,216 출력 토큰, 텍스트/이미지/비디오 입력, 도구 호출(tool calling), OpenAI 및 Anthropic 호환 API), 11/16/26에 정식 플래그십 버전을 출시했습니다. Artificial Analysis는 지능 지수(intelligence index) 39점으로 평가했으며, 작업당 약 $3.65입니다. 프리뷰 모델 ID는 이제 종료되어 표준 `qwen4-max`로 자동 전환되며, 100만 토큰당 $1.50/$4.50(입력/출력, 국제 배포 기준)으로 과금되고, 프리뷰의 한시적 할인은 더 이상 적용되지 않습니다. 알리바바의 현재 가격 페이지에는 국제 배포 기준 100만 토큰 무료 할당량도 나와 있으며, Model Studio 활성화, 모델 출시, 신청 승인 중 더 늦은 시점으로부터 90일간 유효합니다. 출처: [Alibaba Cloud의 Qwen4-Max 문서](https://www.alibabacloud.com/help/en/model-studio/qwen4-max), [AI/TLDR의 프리뷰 요약](https://ai-tldr.dev/releases/qwen-qwen4-max-preview/)(프리뷰 기간과 제한), [Artificial Analysis](https://artificialanalysis.ai/models/qwen4-max), [Jaevis Buildlog의 11/11/26 영상](https://www.youtube.com/watch?v=rqYUsrrBaXM)(Jaevis Buildlog, 11/11/26)과 [11/16/26 영상](https://www.youtube.com/watch?v=Am8j2RniDCs)(Jaevis Buildlog, 11/16/26)에서 다뤘습니다.

> 📑 **이 페이지 목차:** [AMD vs NVIDIA 미니 워크스테이션: 속도 비교](#amd-vs-nvidia-미니-워크스테이션-속도-비교) · [얼마나 들어가는지(메모리)](#얼마나-들어가는지메모리) · [NVIDIA에서 돌리는 법 (llama.cpp CUDA)](#nvidia에서-돌리는-법-llamacpp-cuda) · [AMD에서 돌리는 법 (llama.cpp ROCm 또는 Vulkan)](#amd에서-돌리는-법-llamacpp-rocm-또는-vulkan) · [알려진 llama.cpp 문제](#알려진-llamacpp-문제) · [직접 측정: Ryzen AI Max+ 395 128GB, llama.cpp ROCm](#직접-측정-ryzen-ai-max-395-128gb-llamacpp-rocm)

## AMD vs NVIDIA 미니 워크스테이션: 속도 비교

![AMD Ryzen AI Max+ 395와 NVIDIA GB10 미니 워크스테이션에서 Qwen4-35B-A3B의 디코드 속도 비교, RTX 5090 데스크톱 카드는 참고용, 아래 표 기준](../images/p15_platforms.png)

간단히 정리하면:
- 미니 워크스테이션 중 가장 빠른 것: Ryzen AI Max+ 395에서 DFlash2 드래프트를 쓴 AMD의 HIP EP 스택, 109.5 tok/s(씽킹(thinking) 끄면 101.3).
- llama.cpp와 MTP 기준으로는 Unsloth의 실행에서 GB10이 앞섭니다(84.9 tok/s). GPUwerk의 GB10 실행(68.0)과 저희 Ryzen 실행(68.3)은 거의 비슷합니다.
- 드래프트 없이는 llama.cpp를 쓴 GB10(62.8)과 Ryzen의 HIP EP(63.8)가 거의 비슷합니다. Ryzen에서 llama.cpp는 AMD의 실행에서 37.15~42.22를 냈습니다(저희 실행은 40.5, 커뮤니티의 Strix Halo 실행은 44.8).
- RTX 5090 데스크톱 카드는 GB10의 llama.cpp 최고 기록보다 약 2.6배 빠르게 디코드하지만(224.0 대 84.9, 둘 다 Unsloth 실행에서 MTP 적용), 메모리는 32GB뿐입니다. 두 미니 제품은 모두 128GB입니다.
- 행마다 엔진, 드래프트, 양자화가 다르며, 모든 수치에는 출처 표기(공식, Unsloth, 커뮤니티, 직접 측정)를 그대로 붙였습니다.

**llama.cpp 디코드, 요청 1개 기준** (4비트급 양자화)

| 머신, llama.cpp 빌드, 양자화 | 디코드 tok/s, 드래프트 없음 / MTP 적용 |
|---|---|
| NVIDIA RTX Spark 128GB (GB10), 메인라인, UD-Q4_K_XL | 62.8 / 84.9 (Unsloth, 양자화 배포자, [Unsloth Qwen4 가이드](https://unsloth.ai/docs/models/qwen4)) |
| NVIDIA GB10 (ASUS Ascent GX10), b13171, Q4_K_M | MTP만: 68.0 (커뮤니티, [GPUwerk](https://gpuwerk.com/docs/benchmarks/), 12/13/26) |
| AMD Ryzen AI Max+ 395 128GB, v1.2.0 ROCm 7.14, UD-Q4_K_M | 40.5 / 68.3 (직접 측정, 아래 참고) |
| AMD Ryzen AI Max+ 395, Vulkan | 42.22 / 57.04 (공식, [AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)) |
| AMD Ryzen AI Max+ 395, ROCm | 37.15 / 48.56 (공식, 같은 AMD 페이지) |
| AMD Strix Halo (`gfx1151`), ROCm 7.2.1, UD-IQ4_NL | 44.8 / 62.9; 4K에서 MTP 적용 시 최고 65.2 (커뮤니티, [AkitaOnRails](https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/), 12/4/26) |
| NVIDIA RTX 5090 데스크톱 카드, 32GB, 메인라인, UD-Q4_K_XL | 174.9 / 224.0 (Unsloth, 같은 가이드; 참고용, 미니 워크스테이션 아님) |

- Unsloth의 실행: 메인라인 llama.cpp, 그리디(greedy), 씽킹(thinking) 끔, 코딩 프롬프트. MTP 열은 드래프트 토큰 1개 또는 3개 중 가장 좋은 값입니다. Unsloth의 표에는 AMD 행이 없습니다.
- RTX Spark는 DGX Spark와 같은 GB10 칩을 씁니다([NVIDIA 블로그](https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/); [DGX Spark 페이지](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)).
- AMD는 자사 llama.cpp 수치가 서로 다르게 구성된 시스템에서 측정됐다고 밝혔으므로, 하나의 기준선이 아니라 서로 다른 구성으로 봐야 합니다.
- AkitaOnRails는 칩 이름을 Strix Halo(`gfx1151`, Ryzen AI Max 계열)로만 밝혔습니다. 32K에서 47.2 tok/s, 101K에서 MTP 적용 시 33~35도 함께 보고했습니다.
- GPUwerk는 GB10에서 2비트 GSQ-RCO IQ2_S 양자화에 MTP를 적용해 105.3 tok/s도 기록했습니다. 이 페이지는 4비트급 양자화끼리 비교합니다.
- RTX 5090 메모리 한계: 카드에 GDDR7 32GB (공식, [NVIDIA](https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/)).
  - 4비트 양자화(21~25GB, 아래 참고)는 들어가고, 컨텍스트용으로 7~11GB가 남습니다. Qwen4의 KV 캐시는 작은 편입니다(AkitaOnRails에 따르면 40개 레이어 중 30개가 선형 어텐션(linear attention)을 씁니다).
  - 5비트와 6비트 양자화(26~31GB)는 간신히 들어갑니다.
  - 8비트 양자화(41GB)는 카드에 들어가지 않습니다.

**미니 워크스테이션별 가장 빠른 엔진, 요청 1개 기준**

| 머신, 엔진 | 디코드 tok/s |
|---|---|
| AMD Ryzen AI Max+ 395, HIP EP INT4 (기본 / MTP / DFlash2) | 63.8 / 95.9 / 109.5 (공식, [AMD](https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html)) |
| NVIDIA GB10, llama.cpp + MTP, UD-Q4_K_XL | 84.9 (Unsloth, 위 참고) |

- AMD의 109.5는 씽킹을 켠 상태에서 측정한 값입니다. Unsloth의 실행처럼 씽킹을 끄면 AMD는 101.3(DFlash2)을 제시합니다.
- HIP EP는 DFlash2 드래프트 모델을 쓰고, llama.cpp는 GGUF 안에 포함된 MTP 헤드를 씁니다.

**첫 토큰까지 걸린 시간, 약 32K 토큰 프롬프트 기준** (Ryzen AI Max+ 395)
- AMD HIP EP: 14.54초 (공식, 같은 AMD 페이지).
- llama.cpp ROCm / Vulkan: 39.34초 / 38.34초 (공식, 같은 AMD 페이지).
- 저희가 돌린 llama.cpp ROCm: 37.7~38.3초 (중앙값, 직접 측정, 아래 참고).
- 이 길이의 프롬프트에서는 GB10 수치가 없습니다.

Mac 속도는 저희가 Splash로 측정한 M5 Pro 실행(디코드 217 tok/s)을 포함해 [Mac 페이지](13-local-mac.md#8-mac에서-qwen4-35b-a3b)에 있습니다.

## 얼마나 들어가는지(메모리)

- NVIDIA GB10 (DGX Spark), 64GB(OEM 파트너 전용) 또는 128GB 통합 메모리(unified memory), 대역폭 273GB/s (공식, [NVIDIA](https://www.nvidia.com/en-us/products/workstations/dgx-spark/)).
- AMD Ryzen AI Max+ 395, 최대 128GB, 대역폭 약 256GB/s
  - 공식 사양 기반 추정치입니다: 256비트 LPDDR5x-8000(공식 사양, [AMD](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html); 대역폭 수치는 해당 사양에서 추정한 값입니다).
- 디코드 속도는 대체로 메모리 대역폭에 비례하므로, RAM 용량만큼이나 대역폭도 중요합니다.
- 양자화(quantization) 단계별 필요 메모리(Unsloth의 RAM+VRAM 표 기준, n-그램 임베딩 테이블인 "엔그램(engram)"은 SSD에 둔 상태; 전체 다운로드는 더 큽니다):
  - 1비트: 10~11GB
  - 2비트: 12~16GB
  - 3비트: 17~19GB
  - 4비트: 21~25GB
  - 5비트: 26~28GB
  - 6비트: 29~31GB
  - 8비트: 41GB
  - 출처: Unsloth, 양자화 배포자, [Unsloth Qwen4 가이드](https://unsloth.ai/docs/models/qwen4).
- 128GB 미니 두 제품은 8비트를 포함한 모든 양자화를 긴 컨텍스트까지 여유 있게 담을 수 있지만, 32GB RTX 5090은 8비트 양자화를 담지 못합니다.

## NVIDIA에서 돌리는 법 (llama.cpp CUDA)

- CUDA 지원을 넣어 llama.cpp를 빌드하고, GB10 하드웨어에서는 `sm_121`을 타깃으로 하세요(아래 주의사항 참고). Unsloth 가이드의 권고대로 최신 master 빌드를 쓰세요(Qwen4 지원은 [PR #33626](https://github.com/ggml-org/llama.cpp/pull/33626)에서 들어왔고, 12/3/26 머지).
- [uv](https://docs.astral.sh/uv/getting-started/installation/)를 설치한 다음, 내 메모리 용량에 맞는 양자화 모델을 내려받으세요. 아래 예시는 Linux(Bash)와 Windows(PowerShell)에서 모두 작동합니다.

```text
uv tool run --from huggingface-hub hf download unsloth/Qwen4-35B-A3B-GGUF --include "UD-Q4_K_XL/*" --include "mmproj-BF16.gguf" --local-dir unsloth/Qwen4-35B-A3B-GGUF
```

- 내장된 MTP 드래프트 헤드(draft head)를 써서 서버를 실행합니다. Linux(Bash):

```bash
llama-server \
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf \
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf \
  --load-mode mmap --lazy-mode on \
  -ot per_layer_token_embd=CPU \
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 \
  --spec-type draft-mtp --spec-draft-n-max 2 \
  --jinja -np 1 --port 8080
```

Windows PowerShell, 같은 플래그를 백틱 줄바꿈으로:

```powershell
.\llama-server.exe `
  --model unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_XL/Qwen4-35B-A3B-UD-Q4_K_XL-00001-of-00002.gguf `
  --mmproj unsloth/Qwen4-35B-A3B-GGUF/mmproj-BF16.gguf `
  --load-mode mmap --lazy-mode on `
  -ot per_layer_token_embd=CPU `
  --temp 1.0 --top-p 0.95 --top-k 20 --min-p 0.0 `
  --spec-type draft-mtp --spec-draft-n-max 2 `
  --jinja -np 1 --port 8080
```

- `--load-mode mmap --lazy-mode on -ot per_layer_token_embd=CPU`를 함께 쓰면 n-그램 임베딩 테이블(엔그램)을 필요할 때마다 SSD에서 읽어들여 GPU 메모리와 RAM 밖에 둡니다. Unsloth 가이드와 같은 방식이며, 그 가이드의 메모리 표는 엔그램이 SSD에 남아 있다고 전제합니다.
- `--spec-type draft-mtp --spec-draft-n-max 2`는 모든 Unsloth GGUF에 포함된 MTP 헤드를 켭니다.
- `--jinja`는 모델의 채팅 템플릿(chat template)을 사용하며, 도구 호출(tool calls)에는 이게 필요합니다.
- `-np 1`은 요청을 한 번에 하나씩 처리합니다. 기본값은 자동이며([서버 README](https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md)), NVIDIA 카드에서는 MTP 때문에 서버가 비정상 종료될 수 있습니다. 요청을 하나씩 처리하면 일부 사용자는 이 문제를 피했지만, 모두가 그런 것은 아닙니다(아래 "알려진 llama.cpp 문제" 참고).
- MTP 가속 참고 자료: Unsloth의 [MTP 노트](https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md) (Unsloth, 양자화 배포자, 12/7/26 MTP 업데이트, NVIDIA B200에서 측정):
  - `--spec-draft-n-max 2` 이상을 권장합니다.
  - 드래프트 토큰 3개 기준, 첫 번째 85%, 두 번째 68%, 세 번째 54%가 채택되어 1.51배 가속이 나왔습니다.
- GB10 커뮤니티 측정 결과(MTP 적용): 68.0 tok/s, llama.cpp b13171, Q4_K_M (커뮤니티, [GPUwerk](https://gpuwerk.com/docs/benchmarks/), 12/13/26).

### GB10 빌드 주의사항

아키텍처가 `120a`/`1200`에서 멈추는(SASS는 `sm_120a`까지, PTX는 `compute_90`까지만 있고 `1210` 타깃도 `compute_120` PTX도 없는) llama.cpp CUDA 빌드는 모든 ggml-cuda 커널을 Hopper(`compute_90`) PTX로 조용히 JIT 컴파일해서 실행합니다. 대신 `sm_121`(`CMAKE_CUDA_ARCHITECTURES`에 `1210` 포함)을 타깃으로 빌드하세요([ggml-org/llama.cpp#34651](https://github.com/ggml-org/llama.cpp/issues/34651), 12/27/26 기준 열려 있는 이슈).

## AMD에서 돌리는 법 (llama.cpp ROCm 또는 Vulkan)

- 이 칩에는 macOS가 해당되지 않습니다. 아래 `cmake` HIP 단계와 `./build-hip` 명령은 Linux용입니다.
- Windows에는 미리 빌드된 패키지가 있어 직접 빌드할 필요가 없습니다. PowerShell에서 `winget install llama.cpp`를 실행하세요([설치 문서](https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md)). 이 문서에는 패키지가 어떤 GPU 백엔드를 쓰는지 나와 있지 않습니다. `llama-server --list-devices`를 실행해 내 Radeon이 목록에 있는지 확인하세요([서버 README](https://github.com/ggml-org/llama.cpp/tree/master/tools/server)).
- Linux: Ryzen AI Max+ 395 내장 GPU(`gfx1151`)용으로 llama.cpp를 빌드합니다. ROCm을 설치한 시스템의 llama.cpp 소스 폴더 안에서 진행하세요([ROCm 설치, 소스 다운로드와 빌드 단계](12-local-amd.md)):

```bash
cmake -B build-hip -DGGML_HIP=ON -DGPU_TARGETS=gfx1151 -DCMAKE_BUILD_TYPE=Release
cmake --build build-hip -j
```

- NVIDIA 단계와 같은 방식으로 양자화 모델을 다운로드하세요. 아래 서버 명령은 저희가 측정한 파일인 `UD-Q4_K_M`을 사용합니다(`--include "UD-Q4_K_M/*"`로 다운로드).
- 서버를 매 실행마다 새로, 슬롯 1개로 실행합니다:

```bash
./build-hip/bin/llama-server -m unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja \
  --temp 1.0 --top-p 0.95 --top-k 20 --port 8080
```

Windows PowerShell, `winget`으로 설치한 경우 (한 줄; 저희 속도는 Linux에서만 측정):

```powershell
llama-server -m unsloth/Qwen4-35B-A3B-GGUF/UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja --temp 1.0 --top-p 0.95 --top-k 20 --port 8080
```

- MTP 드래프트 헤드(GGUF 안에 포함됨)를 쓰려면 `--spec-type draft-mtp --spec-draft-n-max 2`를 추가하세요.
- ROCm 빌드는 Vulkan 빌드로 바꿔도 됩니다(`cmake -B build-vk -DGGML_VULKAN=ON -DCMAKE_BUILD_TYPE=Release` 다음 `cmake --build build-vk -j`). 둘 다 위 AMD 공식 수치에서 다뤄집니다.
- `gfx1151`에서는 저희 서버 로그에 K/V 행에 대한 통합 플래시 어텐션(fused flash attention)이 지원되지 않아 비활성화됐다는 경고가 떴습니다(아래 결과 참고). 같은 경고가 다른 셋업에서도 보고되어 아직 열려 있습니다([#35043](https://github.com/ggml-org/llama.cpp/issues/35043)).
- 동시 요청 4개는 저희 머신에서 측정하지 못했습니다. `-np 4 --kv-unified`로 첫 시도를 했는데 멈춰서, 일부 요청이 몇 분 동안 1 tok/s 근처에 머물러 중단했습니다.
- 서드파티(third-party)인 gfx1151 전용 llama.cpp 포크(업스트림 llama.cpp 위에 패치를 얹은 것, MIT 라이선스)는 같은 머신에서 기본 디코드 42~44 tok/s를 보고했습니다. 순정 llama.cpp의 32~35 tok/s보다 높고, 긴 컨텍스트에서 프리필도 더 빠릅니다(커뮤니티, [lide4144/qwen4-gfx1151-engine](https://github.com/lide4144/qwen4-gfx1151-engine) README, ROCm 10.1 / HIP 7.16 기준 결과, 12/18/26 확인). 검증되지 않은 자체 보고 벤치마크 하나로 보시고, 업스트림 llama.cpp 수치로 받아들이지 마세요.

## 알려진 llama.cpp 문제

Qwen4-35B-A3B와 그 엔진 계열(`qwen4exp`)에 관해 아직 열려 있는 사용자 보고이며, 12/27/26에 확인했습니다. 해결 방법은 공식 문서가 아니라 이슈의 댓글에서 가져왔습니다. 확인 시점에 [릴리스 페이지](https://github.com/ggml-org/llama.cpp/releases)의 최신 빌드는 b13729였습니다([릴리스 페이지](https://github.com/ggml-org/llama.cpp/releases/tag/b13729)에 12/27/26 날짜로 표시).

- **NVIDIA CUDA: 서버가 "illegal memory access"(잘못된 메모리 접근) 오류로 비정상 종료** ([#33673](https://github.com/ggml-org/llama.cpp/issues/33673)).
  - 발생 상황: 주로 MTP를 켰을 때. 첫 보고자는 드래프트 깊이 2 이상에 동시 요청 2개일 때 겪었고, 같은 이슈의 다른 사용자들은 요청 1개에서도, 일부는 드래프트 깊이 1에서도 겪음. 이슈에 GB10은 언급되지 않음.
  - 도움이 된 방법: 첫 보고자는 `-np 1`(한 번에 요청 1개) 또는 `--spec-draft-n-max 1`(느려질 수 있음)로 해결됐지만, 모두에게 통하지는 않았음.
  - 그래도 종료되면 MTP 끄기(`--spec-` 플래그 두 개 모두 빼기). 한 사용자는 MTP 없이도 요청 28건 중 1번 종료를 겪음.
- **GB10: 아주 짧은 답변 직후 MTP를 켠 서버가 비정상 종료** ([#35474](https://github.com/ggml-org/llama.cpp/issues/35474)).
  - 발생 상황: 어떤 요청이 토큰을 0개 또는 아주 적게 생성한 뒤 긴 요청이 이어질 때. Qwen4-35B-A3B가 아니라, 같은 `qwen4exp` 엔진 코드를 쓰는 모델인 Qwen3.8-Flash-Next에서 보고됨.
  - 보고자는 MTP 없이는 종료를 겪지 않았으므로, 이 문제가 생기면 `--spec-` 플래그 두 개를 모두 빼세요.
- **GB10: 이미지에 대해 틀린 답변**, GSQ-RCO `IQ3_S` 양자화 사용 시 ([#34457](https://github.com/ggml-org/llama.cpp/issues/34457)). 보고자에 따르면 텍스트 전용 성능에는 영향 없음.
- **같은 프롬프트인데 그리디(greedy) 답변이 달라짐**, 프롬프트를 다르게 배치(batch)할 때 발생하며 GB10에서 확인 ([#33751](https://github.com/ggml-org/llama.cpp/issues/33751)).
  - 같은 이슈의 한 댓글은 Linux의 Radeon 8060S(Strix Halo)에서 Vulkan과 MTP를 쓸 때 b13628 빌드부터 틀린 답변이 나온다고 보고.
  - 해당 사용자는 환경 변수 `GGML_VK_DISABLE_COOPMAT=1`로 정답을 얻음.
  - 이 변수를 설정한 뒤 같은 창에서 `llama-server` 실행. Linux(Bash): `export GGML_VK_DISABLE_COOPMAT=1`. Windows PowerShell: `$env:GGML_VK_DISABLE_COOPMAT="1"`. macOS는 해당 없음: AMD는 이 칩의 지원 OS로 Windows와 Linux만 명시 ([AMD](https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html)).
- **빌드와 백엔드에 따른 출력 차이가 이전 Qwen 모델보다 큼** ([#34491](https://github.com/ggml-org/llama.cpp/issues/34491)). 같은 이슈의 한 사용자는 폴란드어 답변 중간에 중국어나 키릴 문자가 섞여 나옴(CUDA).

## 직접 측정: Ryzen AI Max+ 395 128GB, llama.cpp ROCm

12/17/26 측정. 원본 파일:

- 셋업, 빌드, 서버 명령: [ryzen-ai-max-395-128gb-setup.txt](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-setup.txt).
- MTP 실행:
  - 요청 로그: [ryzen-ai-max-395-128gb-rocm-mtp.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.json).
  - 출력된 표: [ryzen-ai-max-395-128gb-rocm-mtp.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.log).
  - 서버 로그: [ryzen-ai-max-395-128gb-rocm-mtp.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-mtp.server.log).
- 기본(Plain) 실행:
  - 요청 로그: [ryzen-ai-max-395-128gb-rocm-plain.json](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.json).
  - 출력된 표: [ryzen-ai-max-395-128gb-rocm-plain.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.log).
  - 서버 로그: [ryzen-ai-max-395-128gb-rocm-plain.server.log](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-rocm-plain.server.log).
- `llama-bench` 표: [ryzen-ai-max-395-128gb-llama-bench.md](../benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md).
- 각 `.log` 파일의 1번째 줄("Same Mac, ...")은 `speed.py`의 고정 배너로, 그대로 유지했습니다.

### 셋업

| 항목 | 값 |
|---|---|
| 머신 | AMD Ryzen AI Max+ 395, Radeon 8060S (`gfx1151`), 128GB; 시작 시 보고된 VRAM 63,214 MiB(셋업 파일에 기록됨) |
| OS | Ubuntu 24.04.5, ROCm 7.14.0 |
| 엔진 | llama.cpp v1.2.0 (`7b923e6`), `gfx1151`용 HIP 빌드 |
| 모델 | `unsloth/Qwen4-35B-A3B-GGUF`, `UD-Q4_K_M`, 리비전 `3260a77d` |
| 서버 | `llama-server -m Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf -ngl 99 -fa on -c 131072 -np 1 --jinja --temp 1.0 --top-p 0.95 --top-k 20`; MTP 실행 시 `--spec-type draft-mtp --spec-draft-n-max 2` 추가 |
| 클라이언트 | Splash의 [speed.py](https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py), 리비전 dc47951, 동시성(concurrency) 1 |
| 프롬프트 | 짧은 코딩 프롬프트 16개, 출력 최대 1,024토큰, 그리디(greedy), 씽킹(thinking) 끔(클라이언트가 온도 0으로 전송); 33K 토큰 프롬프트, 출력 128토큰짜리 콜드(cold) 요청 3회, 각각 이어서 같은 프롬프트 재실행 |
| 조건 | 다른 이용자도 로그인해 있는 공유 Linux 머신(실행 전 로드 평균 약 4~9); GPU 프로세스는 실행 중 로깅하지 않음 |

### 결과

아래 `speed.py` 표에서 디코드는 요청들의 평균 ± 표준오차이고, 첫 토큰까지 걸린 시간(time to first token)과 프리필(prefill)은 요청들의 중앙값입니다. `llama-bench` 표는 llama.cpp 자체가 3회 반복을 요약한 값입니다.

**짧은 코딩 프롬프트, 한 번에 하나씩**

| 실행 | 디코드 tok/s |
|---|---|
| MTP 드래프트 | 68.3 ± 0.7 |
| 드래프트 없음 | 40.5 ± 0.2 |
| 첫 토큰까지 걸린 시간 (실행 중앙값) | 292~320 ms |

**33K 토큰 프롬프트**

| 측정 항목 | 드래프트 없음 / MTP 드래프트 |
|---|---|
| 프리필 | 880 / 865 tok/s |
| 첫 토큰까지 걸린 시간 | 37.7 / 38.3초 |
| 그 이후 디코드 | 33.4 ± 0.7 / 54.7 ± 1.3 tok/s |
| 같은 프롬프트 재실행 (프리픽스 캐시) | 첫 토큰까지 86 / 91 ms; 디코드 32.9 / 54.2 tok/s |

- 콜드 MTP 요청 3회 중 1회는 멈췄습니다(첫 토큰까지 325초, 프리필 102 tok/s). 공유 머신의 부하 때문으로 보입니다. 위 중앙값은 거의 변하지 않지만(38.3초와 865 tok/s, 이 요청을 빼면 38.2초와 869), 평균을 썼다면 크게 왜곡됐을 것입니다.

**llama.cpp 자체 `llama-bench`** (드래프트 없음, 3회 반복, `-fa 1`)

| 테스트 | tok/s |
|---|---|
| 512토큰 프리필, 빈 컨텍스트 | 1,210 ± 63 |
| 128토큰 디코드, 빈 컨텍스트 | 40.8 ± 1.6 |
| 4K 이후 512토큰 프리필 | 1,157 ± 25 |
| 4K 이후 128토큰 디코드 | 39.7 ± 0.7 |
| 32K 이후 512토큰 프리필 | 751 ± 12 |
| 32K 이후 128토큰 디코드 | 33.8 ± 0.8 |

- MTP 드래프트의 채택률은 86%였고(전체 실행에서 드래프트 토큰 5,851개 중 5,038개 채택), 기본 디코드 대비 1.7배였습니다.
- `llama-bench`와 `speed.py`는 서로 맞습니다. 짧은 컨텍스트에서 기본 약 40 tok/s, 32K에서 약 33~34 tok/s입니다.
- 서버 로그에는 이 장치에서 K/V 행에 대한 통합 플래시 어텐션(fused flash attention)이 지원되지 않아 비활성화됐다는 경고가 있었습니다(레이어 3, MTP 실행에서는 레이어 40도 포함; "usually due to missing support", 보통 지원이 빠져 있어서 생깁니다). 이 빌드에서 긴 프롬프트의 프리필이 느려지는 원인일 수 있습니다.
- AMD 자체의 llama.cpp ROCm 수치(공식)와 비교하면:
  - 기본 디코드: 여기서는 40.5, AMD는 37.15.
  - 약 32K에서 첫 토큰까지 걸린 시간: 여기서는 37.7~38.3초, AMD는 39.34초.
  - MTP 적용 시: 여기서는 68.3, AMD의 48.56보다 높습니다. 드래프트 설정과 프롬프트가 두 실행 사이에 다를 수 있습니다.

### 직접 돌려보기

```bash
git clone --depth 1 https://github.com/incoai/splash /tmp/splash-src   # speed.py
python3 /tmp/splash-src/dev/benchmarks/speed.py --engine my-box http://127.0.0.1:8080/v1 \
  --concurrency 1 --nonce my-box --out my-box.json
```

Windows: `/tmp/splash-src` 대신 `$env:TEMP\splash-src` 같은 폴더를 쓰고, 설치 방식에 따라 `python3` 대신 `python`으로 실행하세요. `speed.py` 줄 끝의 `\`는 Bash 줄바꿈 기호이고 PowerShell에서는 쓸 수 없습니다. 두 줄을 한 줄로 합치거나, 끝의 `\`를 백틱(`` ` ``)으로 바꾸세요.

위 셋업에 맞춰 먼저 `llama-server`를 실행하세요(드래프트 실행이면 MTP 플래그를 추가하세요).

## 📚 출처

이 섹션이 인용하는 모든 공개 페이지입니다. 직접 열어서 확인했습니다:

1. <https://www.alibabacloud.com/help/en/model-studio/qwen4-max>
2. <https://ai-tldr.dev/releases/qwen-qwen4-max-preview/>
3. <https://artificialanalysis.ai/models/qwen4-max>
4. <https://www.youtube.com/watch?v=rqYUsrrBaXM>
5. <https://www.youtube.com/watch?v=Am8j2RniDCs>
6. <https://unsloth.ai/docs/models/qwen4>
7. <https://gpuwerk.com/docs/benchmarks/>
8. <https://www.amd.com/en/developer/resources/technical-articles/2026/day-0-qwen4-35b-a3b-on-amd-ryzen-ai-max.html>
9. <https://akitaonrails.com/en/2026/12/04/llm-open-source-benchmark-qwen-4-35b-the-new-champion/>
10. <https://developer.nvidia.com/blog/code-test-and-deploy-on-one-machine-with-nvidia-rtx-spark/>
11. <https://www.nvidia.com/en-us/products/workstations/dgx-spark/>
12. <https://www.nvidia.com/en-us/geforce/graphics-cards/50-series/rtx-5090/>
13. <https://www.amd.com/en/products/processors/laptop/ryzen/ai-300-series/amd-ryzen-ai-max-plus-395.html>
14. <https://github.com/ggml-org/llama.cpp/pull/33626>
15. <https://docs.astral.sh/uv/getting-started/installation/>
16. <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
17. <https://huggingface.co/unsloth/Qwen4-35B-A3B-GGUF/blob/main/MTP/README.md>
18. <https://github.com/ggml-org/llama.cpp/issues/34651>
19. <https://github.com/ggml-org/llama.cpp/blob/master/docs/install.md>
20. <https://github.com/ggml-org/llama.cpp/tree/master/tools/server>
21. <https://github.com/ggml-org/llama.cpp/issues/35043>
22. <https://github.com/lide4144/qwen4-gfx1151-engine>
23. <https://github.com/ggml-org/llama.cpp/releases>
24. <https://github.com/ggml-org/llama.cpp/releases/tag/b13729>
25. <https://github.com/ggml-org/llama.cpp/issues/33673>
26. <https://github.com/ggml-org/llama.cpp/issues/35474>
27. <https://github.com/ggml-org/llama.cpp/issues/34457>
28. <https://github.com/ggml-org/llama.cpp/issues/33751>
29. <https://github.com/ggml-org/llama.cpp/issues/34491>
30. <https://github.com/incoai/splash/blob/dc47951c3e2b778f3acae00dfd598eaa1be59c1b/dev/benchmarks/speed.py>

---

[🏠 홈](../README.md) · [◀ 내 도구에서 로컬 모델(local model) 사용하기](14-local-tools.md) · [개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요? ▶](16-privacy.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
