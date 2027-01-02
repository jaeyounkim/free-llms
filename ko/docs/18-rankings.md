[🏠 홈](../README.md) · [◀ 개인정보 보호 설정: 학습 끄는 법](17-privacy-settings.md) · [확인 결과 무료가 아님 ▶](19-not-free.md)

# 🏆 무료 모델은 얼마나 좋을까?

무료 모델 중 점수가 공개된 모델의 리더보드(leaderboard) 점수를 정리했습니다. Arena 점수가 있는 모델을 높은 순서로 먼저 싣고, AA Index 점수만 있는 모델을 그다음에 높은 순서로 실었습니다. 추정치는 없습니다: 리더보드가 정확히 그 모델을 올린 경우에만 점수를 표시합니다.

![가장 강력한 무료 모델. 색은 각 모델을 무료로 쓰면서 개인정보를 가장 잘 지키는 방법을 나타냅니다](../images/top_free_models.png)

> 📑 **이 페이지에서:** [📏 세 가지 점수](#-세-가지-점수) · [🧰 직접 비교해보는 도구](#-직접-비교해보는-도구) · [📋 점수가 있는 전체 무료 모델](#-점수가-있는-전체-무료-모델)

## 📏 세 가지 점수

- **Arena**(구 LMArena)
  - 블라인드 1:1 비교 투표로 얻은 사람 선호도([리더보드](https://arena.ai/leaderboard/text)).
  - 높을수록 좋습니다.
- **AA Index**
  - [Artificial Analysis Intelligence Index](https://artificialanalysis.ai/leaderboards/models).
  - 가장 강력한 모델은 약 60~65점입니다.
- **SWE-bench**
  - 실제 GitHub 이슈를 해결한 비율([SWE-bench Verified](https://www.swebench.com/)).

(High)처럼 괄호 안 이름은 리더보드가 테스트한 추론(reasoning) 설정이며, 무료 티어는 더 가벼운 설정으로 동작할 수 있습니다. "무료 이용처"는 개인정보를 가장 잘 지키는 방법부터 나열합니다.

![Artificial Analysis 지능 지수(Intelligence Index) 기준 상위 15개 무료 모델](../images/rankings.png)

## 🧰 직접 비교해보는 도구

- **GenTable** ([gentable.ai](https://gentable.ai/)): AI 모델을 나란히 비교할 수 있는 스프레드시트 스타일 도구로, 입력값은 행으로, 모델은 열로 배치합니다. 현재 퍼블릭 베타(public beta) 단계입니다. [Jaevis Buildlog의 12/1/26 영상](https://www.youtube.com/watch?v=4RvKig2X9IE)에서 다뤘습니다(Jaevis Buildlog, 12/1/26).

## 📋 점수가 있는 전체 무료 모델

1. **Gemini 3.8 Flash (High)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gemini-3.8-flash-high-7fs6) **1496** (14위)
    - 🆓 무료 이용처: Google AI Studio ❌
2. **Gemini 4 Hydrogen (xHigh)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gemini-4-hydrogen-xhigh-wwg2) **1495** (15위) · [AA Index](https://artificialanalysis.ai/models/gemini-4-hydrogen) **51**
    - 🆓 무료 이용처: Google Antigravity 🟡, Google AI Studio ❌
3. **Kimi K3.1 Pro (Max)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/kimi-k3.1-pro-max-0s1y) **1484** (28위) · [AA Index](https://artificialanalysis.ai/models/kimi-k3-1-pro) **43**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, NVIDIA ❌
4. **Gemini 3.6 Flash (High)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gemini-3.6-flash-high-4rs7) **1482** (29위)
    - 🆓 무료 이용처: Google AI Studio ❌
5. **GLM-5.3 (Max)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/glm-5.3-max-5rxy) **1481** (32위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, OpenRouter ✅, Scaleway (일회성 크레딧) ✅, Z.ai Chat 🟡
6. **MiMo-V2.6-Pro**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/mimo-v2.6-pro-5kse) **1480** (34위) · [AA Index](https://artificialanalysis.ai/models/mimo-v2-6-pro) **27**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
7. **[GLM-5.3-Flash](https://huggingface.co/zai-org/GLM-5.3-Flash)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/glm-5.3-flash-hkpj) **1474** (44위) · [AA Index](https://artificialanalysis.ai/models/glm-5-3-flash) **26**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Z.ai Chat 🟡, Freepi ❌
8. **DeepSeek-V4-Pro (High, 20260813)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/deepseek-v4-pro-high-20260813-ml34) **1464** (65위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
9. **[Gemini 3.5 Flash-Lite](https://ai.google.dev/gemini-api/docs/pricing)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gemini-3.5-flash-lite-4n6d) **1455** (81위)
    - 🆓 무료 이용처: Google AI Studio ❌
10. **Qwen3.7-Plus**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/qwen3.7-plus-de35) **1455** (82위)
    - 🆓 무료 이용처: Alibaba Qwen ❌
11. **Claude Sonnet 4.5 (20250929)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/claude-sonnet-4.5-20250929-ybgq) **1455** (84위) · [SWE-bench](https://www.swebench.com/) **70.6%**
    - 🆓 무료 이용처: Amazon Kiro 🟡
12. **[Gemma 4 31B](https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gemma-4-31b-we23) **1452** (86위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, DuckDuckGo ✅, OpenRouter ✅, Google AI Studio ❌, Requesty ❌
13. **MiMo-V2.6-Flash**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/mimo-v2.6-flash-u5nc) **1450** (88위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, OpenCode ✅
14. **GPT-6 Luna (Max)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gpt-6-luna-max-u6w1) **1441** (106위) · [AA Index](https://artificialanalysis.ai/models/gpt-6-luna) **24**
    - 🆓 무료 이용처: DuckDuckGo ✅, JetBrains Junie ✅, OpenAI ChatGPT Free 🟡, OpenAI Codex 🟡
15. **Gemma 4 26B A4B**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gemma-4-26b-a4b-j61z) **1438** (109위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, OpenRouter ✅, Google AI Studio ❌
16. **[Qwen3.8-27B](https://huggingface.co/Qwen/Qwen3.8-27B)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/qwen3.8-27b-at81) **1435** (116위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Groq ✅, Cerebras (일회성 크레딧) ✅
17. **NVIDIA-Nemotron-3-Ultra-550B-A55B (NVFP4)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/nvidia-nemotron-3-ultra-550b-a55b-nvfp4-h6eu) **1427** (128위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, NVIDIA ❌, OpenRouter ❌, Requesty ❌
18. **Mistral Medium 3.5**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/mistral-medium-3.5-co2e) **1426** (130위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
19. **Mistral Large 4**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/mistral-large-4-rfrl) **1425** (135위) · [AA Index](https://artificialanalysis.ai/models/mistral-large-4) **24**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
20. **Claude Haiku 5.5 (High)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/claude-haiku-5.5-high-ffz5) **1422** (139위)
    - 🆓 무료 이용처: DuckDuckGo ✅
21. **NVIDIA-Nemotron-3.5-Super-VL-120B-A12B (NVFP4)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/nvidia-nemotron-3.5-super-vl-120b-a12b-nvfp4-i65h) **1415** (151위) · [AA Index](https://artificialanalysis.ai/models/nemotron-3-5-super-vl) **13**
    - 🆓 무료 이용처: NVIDIA ❌, OpenCode ❌, OpenRouter ❌
22. **[GLM-4.7-Flash](https://huggingface.co/zai-org/GLM-4.7-Flash)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/glm-4.7-flash-dww1) **1365** (215위)
    - 🆓 무료 이용처: Z.ai API platform ✅
23. **Command A (03-2025)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/command-a-03-2025-h5v4) **1354** (226위)
    - 🆓 무료 이용처: Cohere ❌
24. **[gpt-oss-120b](https://huggingface.co/openai/gpt-oss-120b)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gpt-oss-120b-qudo) **1352** (229위) · [SWE-bench](https://www.swebench.com/) **26.0%**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Cloudflare ✅, DuckDuckGo ✅, Groq ✅, Cerebras (일회성 크레딧) ✅
25. **NVIDIA-Nemotron-3.5-Lightning-30B-A3B (NVFP4)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/nvidia-nemotron-3.5-lightning-30b-a3b-nvfp4-m3zl) **1351** (231위)
    - 🆓 무료 이용처: NVIDIA ❌, OpenCode ❌, OpenRouter ❌, Vercel AI Gateway 무료 티어 ❌
26. **[Granite 4.2 30B](https://huggingface.co/ibm-granite/granite-4.2-30b)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/granite-4.2-30b-9td3) **1339** (249위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
27. **[Olmo 3.1 32B Instruct](https://huggingface.co/allenai/Olmo-3.1-32B-Instruct)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/olmo-3.1-32b-instruct-loum) **1329** (260위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
28. **Llama 4 Maverick 17B 128E Instruct**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/llama-4-maverick-17b-128e-instruct-64zn) **1327** (263위) · [SWE-bench](https://www.swebench.com/) **21.04%**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
29. **Llama 4 Scout 17B 16E Instruct**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/llama-4-scout-17b-16e-instruct-j4nv) **1321** (273위) · [SWE-bench](https://www.swebench.com/) **9.06%**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
30. **[gpt-oss-20b](https://huggingface.co/openai/gpt-oss-20b)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/gpt-oss-20b-pyvz) **1318** (281위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Groq ✅
31. **[Granite 4.2 3B](https://huggingface.co/ibm-granite/granite-4.2-3b)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/granite-4.2-3b-h68l) **1290** (306위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
32. **[Granite 4.2 8B](https://huggingface.co/ibm-granite/granite-4.2-8b)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/granite-4.2-8b-ualm) **1289** (308위)
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
33. **Command R+ (08-2024)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/command-r-08-2024-nz3c) **1276** (320위)
    - 🆓 무료 이용처: Cohere ❌
34. **Command R (08-2024)**
    - 🏅 [Arena](https://arena.ai/leaderboard/chat/text/models/command-r-08-2024-cqxl) **1251** (336위)
    - 🆓 무료 이용처: Cohere ❌
35. **DeepSeek V4.1 Flash 1214 (Max)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/deepseek-v4-1-flash) **40**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, OpenCode ✅, DeepSeek Chat 🟡
36. **Muse Ember 1.1 Max**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/muse-ember-1-1) **37**
    - 🆓 무료 이용처: OpenCode ✅
37. **Mistral 5 Flash (Max)**
    - 🏅 [AA Index](https://artificialanalysis.ai/leaderboards/models) **37**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
38. **GLM-5.4 (Max)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/glm-5-4) **37**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Z.ai Chat 🟡
39. **[Amazon Ergo](https://huggingface.co/Amazon-FMR/Ergo)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/amazon-ergo) **35**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
40. **Mistral 5 Nano (Max)**
    - 🏅 [AA Index](https://artificialanalysis.ai/leaderboards/models) **34**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
41. **Tencent Hy4**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/tencent-hy4) **32**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
42. **Muse Glimmer 1.5 (Xhigh)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/muse-glimmer-1-5) **31**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
43. **[Inkling 2 Small](https://huggingface.co/thinkingmachines/Inkling-2-Small)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/inkling-2-small) **28**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Cerebras (일회성 크레딧) ✅
44. **Qwen4 35B A3B (Xhigh)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/qwen4-35b-a3b) **24**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
45. **[Inkling 2 Mini](https://huggingface.co/thinkingmachines/Inkling-2-Mini)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/inkling-2-mini) **19**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒
46. **Beam 1.0**
    - 🏅 [AA Index](https://artificialanalysis.ai/leaderboards/models) **15**
    - 🆓 무료 이용처: 내 컴퓨터에서 실행 🔒, Vercel AI Gateway 무료 티어 ❌
47. **[Command A+](https://docs.cohere.com/docs/rate-limits)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/command-a-plus) **6**
    - 🆓 무료 이용처: Cohere ❌
48. **[North Mini Code](https://docs.cohere.com/docs/rate-limits)**
    - 🏅 [AA Index](https://artificialanalysis.ai/models/north-mini-code) **3**
    - 🆓 무료 이용처: Cohere ❌

## 📚 출처

이 섹션이 인용한 모든 공개 페이지를 직접 열어 확인했습니다:

1. <https://arena.ai/leaderboard/text>
2. <https://artificialanalysis.ai/leaderboards/models>
3. <https://www.swebench.com/>
4. <https://gentable.ai/>
5. <https://www.youtube.com/watch?v=4RvKig2X9IE>
6. <https://arena.ai/leaderboard/chat/text/models/gemini-3.8-flash-high-7fs6>
7. <https://arena.ai/leaderboard/chat/text/models/gemini-4-hydrogen-xhigh-wwg2>
8. <https://artificialanalysis.ai/models/gemini-4-hydrogen>
9. <https://arena.ai/leaderboard/chat/text/models/kimi-k3.1-pro-max-0s1y>
10. <https://artificialanalysis.ai/models/kimi-k3-1-pro>
11. <https://arena.ai/leaderboard/chat/text/models/gemini-3.6-flash-high-4rs7>
12. <https://arena.ai/leaderboard/chat/text/models/glm-5.3-max-5rxy>
13. <https://arena.ai/leaderboard/chat/text/models/mimo-v2.6-pro-5kse>
14. <https://artificialanalysis.ai/models/mimo-v2-6-pro>
15. <https://huggingface.co/zai-org/GLM-5.3-Flash>
16. <https://arena.ai/leaderboard/chat/text/models/glm-5.3-flash-hkpj>
17. <https://artificialanalysis.ai/models/glm-5-3-flash>
18. <https://arena.ai/leaderboard/chat/text/models/deepseek-v4-pro-high-20260813-ml34>
19. <https://ai.google.dev/gemini-api/docs/pricing>
20. <https://arena.ai/leaderboard/chat/text/models/gemini-3.5-flash-lite-4n6d>
21. <https://arena.ai/leaderboard/chat/text/models/qwen3.7-plus-de35>
22. <https://arena.ai/leaderboard/chat/text/models/claude-sonnet-4.5-20250929-ybgq>
23. <https://duckduckgo.com/duckduckgo-help-pages/duckai/chat-models>
24. <https://arena.ai/leaderboard/chat/text/models/gemma-4-31b-we23>
25. <https://arena.ai/leaderboard/chat/text/models/mimo-v2.6-flash-u5nc>
26. <https://arena.ai/leaderboard/chat/text/models/gpt-6-luna-max-u6w1>
27. <https://artificialanalysis.ai/models/gpt-6-luna>
28. <https://arena.ai/leaderboard/chat/text/models/gemma-4-26b-a4b-j61z>
29. <https://huggingface.co/Qwen/Qwen3.8-27B>
30. <https://arena.ai/leaderboard/chat/text/models/qwen3.8-27b-at81>
31. <https://arena.ai/leaderboard/chat/text/models/nvidia-nemotron-3-ultra-550b-a55b-nvfp4-h6eu>
32. <https://arena.ai/leaderboard/chat/text/models/mistral-medium-3.5-co2e>
33. <https://arena.ai/leaderboard/chat/text/models/mistral-large-4-rfrl>
34. <https://artificialanalysis.ai/models/mistral-large-4>
35. <https://arena.ai/leaderboard/chat/text/models/claude-haiku-5.5-high-ffz5>
36. <https://arena.ai/leaderboard/chat/text/models/nvidia-nemotron-3.5-super-vl-120b-a12b-nvfp4-i65h>
37. <https://artificialanalysis.ai/models/nemotron-3-5-super-vl>
38. <https://huggingface.co/zai-org/GLM-4.7-Flash>
39. <https://arena.ai/leaderboard/chat/text/models/glm-4.7-flash-dww1>
40. <https://arena.ai/leaderboard/chat/text/models/command-a-03-2025-h5v4>
41. <https://huggingface.co/openai/gpt-oss-120b>
42. <https://arena.ai/leaderboard/chat/text/models/gpt-oss-120b-qudo>
43. <https://arena.ai/leaderboard/chat/text/models/nvidia-nemotron-3.5-lightning-30b-a3b-nvfp4-m3zl>
44. <https://huggingface.co/ibm-granite/granite-4.2-30b>
45. <https://arena.ai/leaderboard/chat/text/models/granite-4.2-30b-9td3>
46. <https://huggingface.co/allenai/Olmo-3.1-32B-Instruct>
47. <https://arena.ai/leaderboard/chat/text/models/olmo-3.1-32b-instruct-loum>
48. <https://arena.ai/leaderboard/chat/text/models/llama-4-maverick-17b-128e-instruct-64zn>
49. <https://arena.ai/leaderboard/chat/text/models/llama-4-scout-17b-16e-instruct-j4nv>
50. <https://huggingface.co/openai/gpt-oss-20b>
51. <https://arena.ai/leaderboard/chat/text/models/gpt-oss-20b-pyvz>
52. <https://huggingface.co/ibm-granite/granite-4.2-3b>
53. <https://arena.ai/leaderboard/chat/text/models/granite-4.2-3b-h68l>
54. <https://huggingface.co/ibm-granite/granite-4.2-8b>
55. <https://arena.ai/leaderboard/chat/text/models/granite-4.2-8b-ualm>
56. <https://arena.ai/leaderboard/chat/text/models/command-r-08-2024-nz3c>
57. <https://arena.ai/leaderboard/chat/text/models/command-r-08-2024-cqxl>
58. <https://artificialanalysis.ai/models/deepseek-v4-1-flash>
59. <https://artificialanalysis.ai/models/muse-ember-1-1>
60. <https://artificialanalysis.ai/models/glm-5-4>
61. <https://huggingface.co/Amazon-FMR/Ergo>
62. <https://artificialanalysis.ai/models/amazon-ergo>
63. <https://artificialanalysis.ai/models/tencent-hy4>
64. <https://artificialanalysis.ai/models/muse-glimmer-1-5>
65. <https://huggingface.co/thinkingmachines/Inkling-2-Small>
66. <https://artificialanalysis.ai/models/inkling-2-small>
67. <https://artificialanalysis.ai/models/qwen4-35b-a3b>
68. <https://huggingface.co/thinkingmachines/Inkling-2-Mini>
69. <https://artificialanalysis.ai/models/inkling-2-mini>
70. <https://docs.cohere.com/docs/rate-limits>
71. <https://artificialanalysis.ai/models/command-a-plus>
72. <https://artificialanalysis.ai/models/north-mini-code>

---

[🏠 홈](../README.md) · [◀ 개인정보 보호 설정: 학습 끄는 법](17-privacy-settings.md) · [확인 결과 무료가 아님 ▶](19-not-free.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
