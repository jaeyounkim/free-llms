# 변경 이력

이 사이트의 독자 대상 콘텐츠 변경 사항을 최신 날짜 순으로 정리합니다.

## 1/2/27

### 추가됨
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Meta의 개인용 에이전트 앱 Muse 추가(대부분의 용도에 무료, 18세 이상, 미국, EU, 영국, 캐나다, 인도 및 일부 국가에서 제공. Muse 설정에서 옵트아웃하지 않으면 내 데이터를 학습에 사용)
- [💬 무료 채팅 앱](docs/03-chat-apps.md): ChatGPT Free: Live 1.2 음성 채팅 추가(무료 플랜에서는 음성만 지원)
- [💬 무료 채팅 앱](docs/03-chat-apps.md): ChatGPT Free: 예약 작업 추가(활성 작업 최대 3개, 각 작업은 하루 최대 1번 실행)
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Gemini 앱: Android와 iOS의 Gemini Live에서 쓰는 무료 백그라운드 작업 추가(18세 이상. EEA, 영국, 스위스, 나이지리아에서는 제공 안 됨)
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 "Free usage limit reached"(무료 사용 한도에 도달함) 메시지에 대한 도움말 추가: 무료 메시지에는 일일 한도가 있고(수치는 공개 안 됨), 무료 모델에는 OpenCode v2가 필요함
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode v1에서 v2로 옮기는 방법 추가: 버전 확인, v2 데스크톱 앱 직접 다운로드, v1 npm 패키지 먼저 제거, Windows에서는 Chocolatey나 Scoop을 사용하지 않기
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 `curl` 설치 명령은 Windows의 Git Bash에서 실행된다는 점과, macOS, Windows, Linux용 데스크톱 앱이 있다는 점 추가
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): macOS, Linux, Windows용 Qoder CLI 설치 단계 추가(Arm용 Windows는 현재 지원되지 않음)
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): LM Studio로 Claude Code를 쓰는 방법 추가, macOS, Linux, Windows PowerShell용 명령 포함
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): Aider용 Ollama API 키를 설정하는 Windows 명령을 macOS·Linux용 명령 옆에 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): Docker 없이 쓸 수 있는 Windows, macOS, Linux용 무료 설치형 앱 Open WebUI Desktop 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): LM Studio, llama.cpp, vLLM을 Open WebUI에 연결하는 단계 추가
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Xing4.1-Flash 추가(Artificial Analysis Intelligence Index 점수 33)
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): 무료 아님 목록에 Amp 추가: Amp Free(하루 $10 상당의 무료 사용)는 2/10/26부터 신규 가입이 마감되었으며, $0 Hobby 플랜은 본인의 구독, API 키 또는 유료 Amp 크레딧이 필요함
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): 무료 아님 목록에 Replit Starter 플랜 추가: 2026년 11월부터 신규 빌더(builder)에게는 가입이 마감됨. 대상이 되는 신규 사용자는 3일 무료 체험으로 Replit Core를 써 볼 수 있음
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Together AI의 첫 크레딧 구매 최소 금액 $15의 출처로 Together AI의 결제(billing) 페이지 추가

### 변경됨
- [💬 무료 채팅 앱](docs/03-chat-apps.md): ChatGPT Free: 무료 모델이 무엇인지(GPT-6 Luna 또는 GPT-5.6 Luna) OpenAI의 페이지마다 다르게 안내한다는 점 명시
- [💬 무료 채팅 앱](docs/03-chat-apps.md): ChatGPT Free: Intel Mac용 데스크톱 앱의 공식 지원이 1/15/27에 종료된다는 점 명시(이미 설치한 앱은 비활성화되지 않음)
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 "Not stated"(명시 안 됨) 개인정보 보호 안내 교체: OpenCode의 예외 목록에 없는 모델은 데이터 무보관과 학습 안 함이라는 기본 정책을 따름
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 빠른 추천의 Junie Lite 종료일 안내 업데이트: 1/2/27에 JetBrains 홈페이지에는 여전히 12/31/26이 표시되어 있었지만, 문서에는 무료 티어가 만료되지 않는다고 되어 있음
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Claude Free: Usage Policy(사용 정책) 위반으로 표시된 채팅의 보관 기간 명확화(입력과 출력은 최대 2년, 안전 분류 점수는 최대 7년)
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): OpenCode Zen: DeepSeek V4.1 Flash 1214 Free와 Hy4.1 flash Free가 데이터 무보관·학습 안 함으로 안내되어 있다는 점 명시
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): ChatGPT Free: iOS와 Android의 옵트아웃 단계를 Home(홈) 탭이 보이면 그 탭에서 시작하도록 업데이트

## 1/1/27

### 추가됨
- [🆓 Free LLM Models](README.md): Junie Lite 데이터 공유를 끄는 방법 링크 추가. 비상업용 JetBrains IDE 라이선스에서는 이 공유가 기본으로 켜져 있음
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): JetBrains의 Junie Local 추가(무료, 내 컴퓨터에서 Qwen3.6-27B 또는 Qwen3.8-3.6-27B-blend 실행. M4 이상에 48 GB RAM을 갖춘 macOS 26 이상, 또는 12 GB VRAM의 NVIDIA RTX GPU를 갖춘 Windows 11 필요). macOS와 Windows 설치 단계 포함, Linux 지원은 안내되어 있지 않음
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): OpenCode의 Crux-Alpha Free 추가(한시적 무료, 계정 필요 없음. 데이터가 학습에 사용될 수 있음. 미국에서는 사용할 수 없음)
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 개인정보 보호 표시 목록에 🔒 로컬 표시 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): 로컬 도구 안내에 LM Studio의 LM Link 추가: 노트북, iPhone, iPad에서 성능이 더 좋은 컴퓨터의 모델 사용. 미리 보기 기간에는 기기 5대까지 무료(접근 권한은 순차적으로 배포 중, 로그인 필요), Windows, macOS, Linux 설정 단계 포함
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): 내 데이터가 보관되거나 사용되는 것을 원하지 않으면 피해야 할 OpenCode 모델에 Crux-Alpha Free 추가(체험용으로만 사용, 미국에서는 사용할 수 없음)
- [🆓 Free LLM Models](README.md): Kimi의 주간 제품 업데이트를 가리키는 Kimi K3.2 Flash 링크 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Anthropic은 OpenRouter 같은 어떤 게이트웨이(gateway)를 통해서든 Claude가 아닌 모델로 Claude Code를 쓰는 것을 지원하지 않는다는 참고 사항 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): VS Code가 2027년 2월에 이전 Local 에이전트 하네스(harness)를 제거할 예정이며, Copilot 하네스에서 내 모델을 쓰는 기능은 실험적이라 바뀌거나 없어질 수 있다는 주의 사항 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): OpenCode의 무료 채팅 모델은 OpenCode 안에서만 작동하며 Claude Code, Codex, 다른 앱에서는 쓸 수 없다는 참고 사항 추가
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): 무료가 아닌 목록에 Ollama 클라우드 모델 추가(토큰 단위 과금, 무료 클라우드 사용 허용량은 안내되어 있지 않음. Pro는 월 $20이며 $60의 사용 크레딧 포함. 내 컴퓨터에서 모델을 실행할 때는 구독이 필요 없음)

### 변경됨
- [🆓 Free LLM Models](README.md): Junie Lite를 추천하는 곳 변경: 이제 JetBrains IDE와 터미널용으로 안내하며, VS Code용에서는 제외
- [🆓 Free LLM Models](README.md): Junie Lite 종료일 안내 업데이트: 1/1/27에 홈페이지에는 여전히 혜택이 12/31/26까지 유효하다고 되어 있었지만, 문서에는 무료 티어가 만료되지 않는다고 되어 있음
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): OpenCode 개인정보 보호 안내 업데이트: 무료 모델 12개 중 8개가 학습 안 함·데이터 무보관 기본 원칙의 예외(이전에는 11개 중 7개)
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Junie Lite 종료일 안내 업데이트: 12/31/26이 지난 1/1/27에도 JetBrains 홈페이지에는 이 날짜가 그대로 표시되어 있었지만, 문서에는 무료 티어가 만료되지 않는다고 되어 있음
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Jules 업데이트: 서비스 종료 예정일 12/31/26이 지나 무료 제공이 끝남
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Gemini 앱 설명 명확화: History를 끄고 피드백을 보내지 않으면 Google은 이후 채팅을 학습에 사용하지 않으며, 임시 채팅은 학습에 사용되지 않음
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Vercel AI Gateway의 요청별 학습 안 함 설정 설명 명확화: 모든 플랜에서 추가 비용 없이 작동하고, 내 제공업체 키를 쓰는 요청에는 적용되지 않으며, 조건을 지키는 제공업체가 없으면 요청이 실패함
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Vercel의 팀 전체 제한과 데이터 무보관에는 유료 플랜, 구매한 크레딧(무료 크레딧은 해당 안 됨), 또는 활성 상태의 Token Pass가 필요하다는 점 명확화
- [🆓 Free LLM Models](README.md): Claude Sonnet과 Claude Haiku 링크를 Anthropic의 현재 요금 페이지 주소로 업데이트
- [🆓 Free LLM Models](README.md): Kimi API Platform 링크를 현재 주소로 업데이트
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Google Jules 업데이트: 발표된 서비스 종료 예정일 12/31/26이 지나 무료 제공이 끝남
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Fireworks AI의 무료 파인튜닝(fine-tuning) 제공 종료일이 1/7/27임을 명확화

## 12/31/26

### 추가됨
- [🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](docs/16-privacy.md): OpenCode Zen 개인정보 보호 상세 내용에 Crux-Alpha Free 추가: 체험용으로만 사용, 개인 정보나 기밀 데이터 입력 금지, 프롬프트는 보관되어 모델 개선에 사용될 수 있음, 미국과 EU 밖에서 호스팅, 미국에서는 사용할 수 없음
- [🔐 비공개 무료 모델](docs/07-private-models.md): 사용자 데이터로 절대 학습하지 않는다고 밝힌 OVHcloud AI Endpoints 추가: playground(체험 화면)에서는 API 키 없이 모델당 분당 요청 2회, 키가 있으면 분당 400회(키를 쓰려면 결제 수단 등록 필요)
- [🔐 비공개 무료 모델](docs/07-private-models.md): OVHcloud의 Olala-v1.0-mini-7A1B 추가(무료, 채팅과 도구 호출(tool calling), 32K 컨텍스트)
- [🔐 비공개 무료 모델](docs/07-private-models.md): OVHcloud의 Olala-v1.0-summarise 추가(무료, 요약, 62K 컨텍스트)
- [🔐 비공개 무료 모델](docs/07-private-models.md): OVHcloud의 Olala-v1.0-translate 추가(무료, 번역, 8K 컨텍스트)
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode 무료 모델에 Crux-Alpha Free 추가(한시적 무료, 공개된 한도 없음, 1,048,576 토큰(token) 컨텍스트). 데이터를 보관해 학습에 사용할 수 있고, 미국과 EU 밖에서 호스팅되며, 미국에서는 사용할 수 없음
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 Big Pickle, DeepSeek V4.1 Flash 1214 Free, MiMo-V2.6-Flash Free 컨텍스트 창 추가: 200,000 토큰, 출력은 최대 32,000 토큰(이전에 MiMo에는 Xiaomi의 일반 수치인 1M이 표시되어 있었음)
- [OpenCode 무료 모델](docs/05-opencode.md): Tidepool Alpha Free(1,048,576 토큰), Iceman Free(262,144), Flint 1.1 Free(262,144), Muse Ember 1.1 Free(1,048,576), Jev 1.13 Free(64,000)의 컨텍스트 창 추가
- [OpenCode 무료 모델](docs/05-opencode.md): Flint 1.1 Free(도구 호출을 쓰는 코딩)와 Muse Ember 1.1 Free(에이전트 작업)가 어떤 일에 좋은지 추가
- [🔌 무료 모델 API](docs/06-free-apis.md): Google AI Studio의 실시간 음성·영상 모델 Gemini Live Duplex 1 추가(무료 티어: 동시 세션 1개, 분당 요청 5회, 분당 65,000 토큰, 일일 요청 5회. 무료 사용분은 Google 모델 학습에 사용될 수 있음)
- [🔌 무료 모델 API](docs/06-free-apis.md): Cohere의 번역 모델 North Small Translate 추가(무료 체험 키: 월 1,000회 호출, 프로덕션이나 상업적 용도로는 사용 불가. 입력과 출력은 Cohere 모델 개선에 사용될 수 있음)
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): 회사나 팀 정책이 로그인 없이 쓰는 OpenCode 무료 티어를 차단할 수 있다는 참고 사항 추가
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): "MoE (mixture of experts)"(전문가 혼합) 용어 추가: 여러 전문 부분으로 이루어지고, 토큰마다 그중 일부만 작동하는 모델
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): "Zero data retention (ZDR)"(데이터 무보관) 용어 추가: 제공업체가 답변한 뒤에는 프롬프트와 답변을 저장하지 않음. 법률과 오용에 관한 예외 있음
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): "Opt-out"(옵트아웃) 항목에 내용 추가: Gemini Apps는 History(기록)를 꺼도 새 채팅을 약 2개월 동안 저장함
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Intel Mac 사용자를 위한 안내 추가: OpenAI가 1/15/27에 Intel Mac에서 Codex CLI, 해당 IDE 확장, ChatGPT 데스크톱 앱의 공식 지원을 종료함. 이미 설치한 것은 비활성화되지 않음
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Copilot에서 MAI Code 1.1 Flash와 Flint NVFP4를 내 컴퓨터에서 실행하기 위한 GitHub의 llama.cpp 다운로드 단계는 Windows Arm64 CUDA 빌드용이라는 참고 사항 추가

### 변경됨
- [🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](docs/16-privacy.md): OpenCode Zen 무료 모델 중 데이터 무보관·학습 안 함 기본 원칙의 예외인 모델 수를 11개 중 7개에서 12개 중 8개로 변경
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 모델 데이터베이스가 Tidepool Alpha Free를 deprecated(지원 중단 예정)로 표시하고 있으며, 실시간 모델 목록에는 여전히 없다는 점 명시
- [OpenCode 무료 모델](docs/05-opencode.md): 이미지 입력이 일시적으로 꺼져 있어 Nemotron 3.5 Super VL Free는 현재 OpenCode에서 텍스트만 지원한다는 점 명시
- [OpenCode 무료 모델](docs/05-opencode.md): Windows용 OpenCode 설치 단계를 PowerShell에서 WinGet을 쓰는 방식으로 변경, npm은 대안
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode 호스팅 안내 변경: 모델은 미국과 EU에서 호스팅되지만 예외가 있음(더 이상 전부는 아님)
- [🔌 무료 모델 API](docs/06-free-apis.md): SambaNova 업데이트: 여전히 무료가 아니며, 이제 문서에 모든 계정은 연결된 결제 수단과 구매한 크레딧이 필요하다고 되어 있음. 카드가 필요 없던 예전 무료 티어는 더 이상 안내되지 않음
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): OpenCode 빠른 시작 수정: 무료 모델은 계정이 필요 없으므로 로그인 단계 삭제
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Windows용 OpenCode 설치 단계를 PowerShell에서 WinGet 또는 npm을 쓰는 방식으로 변경. `curl` 명령은 PowerShell에서 작동하지 않으며 WinGet은 최신 버전보다 늦을 수 있다는 참고 사항 포함
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Jules 종료 안내 변경: 필요한 것은 12/31/26까지 내보내야 하며, 내보내는 방법은 출처 페이지에 있음

## 12/30/26

### 추가됨
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): 현재 Junie Lite 모델(GPT-6 Luna, 바뀔 수 있음)과 JetBrains가 할당량 수치를 공개하지 않는다는 점 추가
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Windows(PowerShell), macOS, Linux에서 Gemini API 무료 티어를 호출하는 Python 단계 추가, Windows 사용자는 WSL이 필요 없음
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): GitHub Copilot에서 MAI Code 1.1 Flash와 Flint NVFP4를 내 컴퓨터에서 실행하는 방법 추가(공개 프리뷰, NVIDIA GPU가 있는 Windows 전용, GitHub AI Credits를 쓰지 않음). 필요한 메모리와 디스크(MAI는 RAM 96 GB와 디스크 60 GB, Flint는 RAM 48 GB와 디스크 23 GB), llama.cpp 버전, Copilot CLI 단계, 오프라인 모드, MAI의 256K 컨텍스트 창(context window) 안내 포함
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Ollama 채팅을 끝내는 방법 추가: `/bye` 입력
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Ollama가 내 컴퓨터에서만 작동하도록 클라우드 기능을 끄는 방법 추가, macOS, Linux, Windows용 단계 포함
- [OpenCode 무료 모델](docs/05-opencode.md): 로그인하지 않은 경우 회사나 팀 정책이 OpenCode의 무료 모델을 차단할 수 있다는 참고 사항 추가
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): macOS, Linux, Windows용 Junie CLI 설치 단계 추가, 무료 Junie Lite 모델을 고르는 방법 포함
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): JetBrains IDE에서는 Air를 사용하라는 참고 사항 추가: 기존 Junie 플러그인은 2026.3 버전에서 꺼져 있고, 2026.2에서는 12/3/26에 작동을 중단할 예정이었음
- [🔌 무료 모델 API](docs/06-free-apis.md): 무료 API 페이지에 NVIDIA API Catalog 설정 단계 추가: 기본 URL, 키를 받는 방법, 무료 한도(대부분의 모델에서 분당 요청 최대 40회). NVIDIA는 무료 체험의 입력과 출력을 AI 모델 개선에 사용할 수 있음

### 변경됨
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Junie Lite 종료일 참고 사항 변경: JetBrains 문서는 상시 무료 티어라고 하지만, 홈페이지와 출시 게시글에는 여전히 12/31/26까지 유효하다고 되어 있으므로 1/1/27부터 다시 확인 필요
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode 시작 단계 수정: 무료 채팅 모델은 계정이 필요 없음(이전에는 페이지에 무료 로그인이 필요하다고 되어 있었음)
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Freepi CLI: 이제 Particle-1만 무제한 무료(한시적). DeepSeek V4.1 Flash와 GLM 5.3 Flash는 여전히 무료지만 일일 사용 허용량에서 차감되며 혼잡할 수 있음

## 12/29/26

### 추가됨
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): AMD PC용 Windows 간편 설치법 추가: Adrenalin의 "AI Bundle" 옵션이 Ollama, LM Studio, ComfyUI, PyTorch를 클릭 한 번으로 설치(Radeon RX 7700 시리즈 이상 또는 Ryzen AI 300, AI 400, AI Max)
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): 32 GB Radeon AI PRO R9700이나 Ryzen AI Max+에서 써 볼 모델로 Qwen4 35B A3B 추가, AMD가 먼저 공개한 Windows와 Ubuntu 속도 수치 포함
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): Linux용 LM Studio 추가: x64와 ARM64용 AppImage, Ubuntu 20.04 이상 필요, 22보다 새 버전은 충분히 테스트되지 않음
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): Token(토큰): 영어 기준 대략적인 분량 안내 추가(100 토큰은 약 75단어)
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): Rate limit(요청 한도): Groq에서는 어느 한도든 먼저 도달한 것에서 멈추며, 초과하면 429 Too Many Requests 오류가 반환된다는 내용 추가
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Freepi CLI 항목에 Particle-1과 GLM 5.3 Flash 추가: 둘 다 무료이며, Freepi가 Free Unlimited(무료 무제한)로 표시하는 동안에는 일일 사용 허용량에서 차감되지 않음
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 무료 플랜이 있는 코딩 앱 겸 CLI인 Qoder 추가: 일일·월간 한도가 있는 기본 모델(수치 공개 안 됨)과, 자격이 되는 신규 이용자에게 300 크레딧이 포함된 1회성 2주 Pro 체험 제공
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Splash 1.9.3을 쓰는 Mac용 Mistral 5 Nano (preview) 추가: 텍스트와 이미지 입력, 실행 명령, 메모리 사용량, 대기업과 호스팅 사업자에 대한 라이선스 제한
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): 32GB 이상 Mac용 Ollama 모델 Muse Glimmer 1.5 추가(19GB 다운로드, Apache 2.0 라이선스)
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Homebrew 대신 Mac 앱으로 Ollama를 설치하는 단계 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): oMLX 메뉴 막대 앱을 설치하는 Homebrew 명령 추가: `brew install --cask omlx`
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Beam 1.0 추가(Artificial Analysis Intelligence Index 점수 15)

### 변경됨
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): API key(API 키): 키를 저장하는 명령을 macOS/Linux용과 Windows PowerShell용으로 나누고, PowerShell 방식은 현재 창에서만 유지된다는 점을 명시
- [📖 용어집: 이 페이지들에 나오는 단어를 쉬운 말로](docs/02-glossary.md): Opt-out(옵트아웃): Gemini Apps에서 History(기록)를 끄면 되는 일(이후 채팅은 피드백을 보내지 않는 한 학습에 사용되지 않음)과 되지 않는 일(이미 사람이 검토한 채팅은 최대 3년간 보관)을 설명
- [🔌 무료 모델 API](docs/06-free-apis.md): NVIDIA Nemotron 3.5 Lightning 30B 업데이트: 자체 모델 페이지의 무료 엔드포인트, 1M 토큰 컨텍스트
- [🔌 무료 모델 API](docs/06-free-apis.md): Cerebras의 GPT OSS 120B와 Qwen 3.8 27B 설명에서 무료 체험 한도를 맨 앞으로 이동(한도 변동 없음)
- [🔌 무료 모델 API](docs/06-free-apis.md): Cerebras의 Inkling 2 Small 설명에서 1/13/27 종료일과 무료 체험 한도를 맨 앞으로 이동(수치 변동 없음)
- [🔌 무료 모델 API](docs/06-free-apis.md): NVIDIA Nemotron 3.5 Decision 8B 설명 문구 수정(무료 제공 조건 변동 없음)
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Splash 버전을 1.9.2에서 1.9.3(12/28/26)으로 업데이트
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): oMLX의 Homebrew 업그레이드 명령을 `brew update && brew upgrade jundot/omlx/omlx`로 변경
## 12/27/26

### 추가됨
- [OpenCode 무료 모델](docs/05-opencode.md): Tidepool Alpha Free가 OpenCode의 모델 페이지에는 아직 있지만 실시간 모델 목록에는 없다는 참고 사항 추가(12/27/26 확인), `/models`에 보이지 않으면 다른 모델을 선택
- [OpenCode 무료 모델](docs/05-opencode.md): Node.js 없이 Windows에 OpenCode를 설치하는 방법 추가: x64 또는 ARM64용 프로그램 직접 다운로드
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 광고 수익으로 운영되는 코딩 에이전트 Freebuff 추가(무료, 카드 필요 없음: 매일 30시간 사용량 충전, DeepSeek V4.1 Flash로는 하루 15시간, Fast 버전으로는 10시간 해당; 일부 모델과 기능은 AI 학습용으로 프롬프트와 코드를 수집)
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 광고 수익으로 운영되는 터미널 코딩 에이전트 Freepi CLI 추가(한시적으로 DeepSeek V4.1 Flash 무제한 무료, 카드 필요 없음, 로그인 필요; 기본적으로 세션을 학습에 사용하며 직접 끌 수 있는 옵트아웃 없음)
- [🔌 무료 모델 API](docs/06-free-apis.md): Gemini API 무료 티어에 Gemini Helium 추가(입력·출력 토큰 무료, 1,048,576 토큰 컨텍스트; 요청 한도 공개 안 됨; 무료 티어 데이터는 학습에 사용될 수 있음)
- [🔌 무료 모델 API](docs/06-free-apis.md): Gemini API 무료 티어에 실시간 음성·영상 모델 Gemini Live 1 추가(분당 요청 5회, 분당 토큰 65,000개, 일일 요청 20회, 동시 세션 5개; 무료 티어 데이터는 학습에 사용될 수 있음)
- [🔌 무료 모델 API](docs/06-free-apis.md): NVIDIA의 무료 엔드포인트에 분류, 라우팅, 채점용 Nemotron 3.5 Decision 8B 추가(요청 한도 공개 안 됨; 체험 데이터는 학습에 사용될 수 있음)
- [🔌 무료 모델 API](docs/06-free-apis.md): Gemini API 한도의 작동 방식 추가: 키가 아니라 프로젝트 단위로 적용되며, 일일 한도는 태평양 시간 자정에 초기화
- [🔐 비공개 무료 모델](docs/07-private-models.md): 같은 모델이라도 제공업체마다 개인정보 보호 조건이 다를 수 있다는 경고 추가: Flint 1.1은 OpenRouter에서는 학습에 사용되지 않지만, OpenCode의 무료 Flint 1.1은 모델 개선에 내 데이터를 사용할 수 있으며, 둘 다 프롬프트를 최대 30일간 보관할 수 있음
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 LangChain raven-1 추가(무료, 일일 요청 50회; AI 에이전트 실행 결과를 채점하는 결정 모델이며 채팅 모델이 아님; 프롬프트는 최대 16,000 토큰)
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 Perplexity Decider V1.3 추가(무료, 일일 요청 50회; 텍스트와 이미지용 결정 모델이며 채팅 모델이 아님)
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 Perplexity Decider Flash V1.3 추가(무료, 일일 요청 50회; Decider V1.3의 작은 버전이며 채팅 모델이 아님)
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 Respan Span-01 Lite 추가(무료, 일일 요청 50회; 대화 속 행동을 채점하며 채팅 모델이 아님)
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 Ant Digital LingDT Decision Fast 1.0 추가(무료, 일일 요청 50회; 결정 모델이며 채팅 모델이 아님)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): MedGemma 2 추가(Google, 4B와 26B 건강 AI 모델, Google의 맞춤 건강 AI 약관에 따라 내 컴퓨터에서 무료 실행)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): pplx-decider 추가(Perplexity, 27B 결정 모델, 17GB 다운로드, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): pplx-decider-flash 추가(Perplexity, 4B 결정 모델, 5.6GB 다운로드, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): AutoTrust Jev 추가(9B, 27B-VL, 35B 결정 모델, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Hy4.1 flash 추가(Tencent, 총 220B에 활성 12B, 텍스트와 이미지 입력, 1M 토큰 컨텍스트, 대형 모델 호스팅 업체에 제한이 있는 맞춤 라이선스)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Agent-Venus-35BA3B 추가(Ant Group, 총 35B에 활성 3B, 에이전트 모델, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Agent-Venus-125BA6B 추가(Ant Group, 총 125B에 활성 6B, 에이전트 모델, Qwen Community License 1.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): INTELLECT-4 추가(Prime Intellect, 총 284B에 활성 13B, 1M 토큰 컨텍스트, MIT 라이선스)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Beam 1.0 추가(Reflection, 총 501B에 활성 23B, 1M 토큰 컨텍스트, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Nemotron-Labs Dory2.0-4B 추가(NVIDIA, 4B, 최대 256K 토큰 컨텍스트, OpenMDW 1.1 라이선스)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Neutrino-2 추가(Fermion Research, 26.4B를 4.80 GB로 압축, 연구·교육·개인 용도로 무료)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): 내 컴퓨터에서 실행하기 페이지에 "decision model"(결정 모델)이 무엇인지 짧은 설명 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Mac 엔진별 최소 macOS 버전 표 추가: Ollama 앱과 LM Studio는 macOS 14, pip으로 설치한 MLX와 oMLX는 macOS 15, Splash는 macOS 26.4와 M3 이상 필요
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Homebrew의 사전 빌드된 Ollama는 macOS 15부터 지원하므로 macOS 14 사용자는 Ollama 앱을 설치해야 한다는 참고 사항 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Ollama의 `qwen3.8` 다운로드 크기(18~19GB, 16GB Mac에는 너무 큼)와 16GB용 대안 `qwen3.5:9b`(6.6~7.6GB) 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): MLX 0.33.0(12/17/26)부터 macOS 14와 Python 3.10용 사전 빌드 배포가 중단되었다는 참고 사항 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): LM Studio의 하드웨어 적합성 필터 위치 추가: 버전 0.4.29(11/25/26)부터 Model Search의 왼쪽 사이드바
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): `llama serve`로 포트 하나에서 여러 llama.cpp 모델을 실행하는 방법, 중지 방법, SSH 관련 Windows 참고 사항 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): Open WebUI 설치 후 다음 단계 추가: 나만의 비밀 키 설정, `http://localhost:3000` 열기, 첫 번째(관리자) 계정 만들기
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): AMD Ryzen AI Max+ 395에서 Qwen4-35B-A3B를 실행하기 위한 Windows(PowerShell) 설치·서버 명령과, 이 칩에는 macOS가 해당되지 않는다는 참고 사항 추가
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): NVIDIA GB10의 알려진 llama.cpp 문제 추가: MTP를 켠 상태에서 아주 짧은 답변 뒤에 긴 요청이 이어지면 서버가 중단될 수 있음(같은 엔진 코드를 쓰는 Qwen3.8-Flash-Next에서 보고됨); MTP를 끄면 피할 수 있음
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Kiro (Free Tier) 개인정보 보호 단계에 Kiro CLI 옵트아웃 명령 추가: 하나는 내 콘텐츠가 서비스 개선에 사용되는 것을 중단하고, 다른 하나는 선택 사항으로 텔레메트리(telemetry)를 끔(Windows, macOS, Linux)
- [🆓 Free LLM Models](README.md): 무료 OpenRouter 모델 2종의 링크 추가: INTELLECT-4(Prime Intellect)와 Particle-1(Particle AI)
- [🆓 Free LLM Models](README.md): OpenCode의 Hy4.1 flash Free 링크 추가
- [🆓 Free LLM Models](README.md): 채팅 앱 모델 링크 추가: Gemini Helium, Neon, Carbon, Claude Sonnet 5.6, GPT-6.1 Terra, GPT-6.2 Sol
- [🆓 Free LLM Models](README.md): Qwen4-Max와 GLM-5.4 링크 추가
- [🆓 Free LLM Models](README.md): 오픈 웨이트 모델 링크 추가: Amazon Ergo, Hy4, Inkling 2 Mini, Inkling 2 Small, Molmo3-8B, MolmoWeb2, Clover 2, SenseNova-Loop-9B, Ternary Bonsai 2.5 27B, Unlimited SVG, Mistral 5 Nano, Mistral 5 Flash, Muse Glimmer 1.5, Nemotron 3.5 Decision, Nemotron-Labs Cascade-3-30B-A3B, Clef 2, d3.1-nano, Laguna XS 2.1, Loyal 6GB, Flint 1.1, Ripple-65B Preview
- [🆓 Free LLM Models](README.md): Mistral Vibe 코딩 도구 링크 추가
- [🆓 Free LLM Models](README.md): SKT, Kakao, KT 컨소시엄의 한국 서비스 Modu AI(A.ll, 톡톡박사, 이음큐브) 링크 추가
- [🆓 Free LLM Models](README.md): 다음 모델 제작사의 링크 추가: Amazon (FMR), Tencent (Hy), Thinking Machines Lab, Ai2, Kitani AI, SenseNova (SenseTime), PrismML, Baidu, Meta (Muse), Cloudflare (Clef), Semantic Router Labs, Poolside, Loyal AI, Recursive, Ricursive Intelligence, Prime Intellect, Particle AI
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Ling 3.3 Flash 추가(Artificial Analysis Intelligence Index 점수 41)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 GLM-5.4 추가(Artificial Analysis Intelligence Index 점수 37, Max 설정 기준)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Amazon Ergo 추가(Artificial Analysis Intelligence Index 점수 35)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Mistral 5 Nano 추가(Artificial Analysis Intelligence Index 점수 34, Max 설정 기준)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Hy4 추가(Artificial Analysis Intelligence Index 점수 32)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): 순위 데이터에 Inkling 2 Small 추가(Artificial Analysis Intelligence Index 점수 28)

### 변경됨
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Junie Lite 업데이트: 현재 GPT-6 Luna로 작동하며, JetBrains의 페이지들은 종료일에 대해 서로 다르게 안내함(문서는 만료되지 않는다고 하고, 홈 페이지는 12/31/26까지 유효하다고 함)
- [🔌 무료 모델 API](docs/06-free-apis.md): Gemini Helium이 Gemini 4 Hydrogen의 후속 모델이며, Hydrogen의 종료일은 발표되지 않았음을 명시
- [🔐 비공개 무료 모델](docs/07-private-models.md): 무료 Junie Lite 제공은 여전히 12/31/26에 종료되며, 12/27/26 기준으로 더 늦은 날짜는 표시되지 않았음을 명시
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): 표기된 최신 llama.cpp 빌드를 b13721에서 b13729로 변경(12/27/26)
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): DeepSeek API 피크 시간대를 명확히 함: 중국 공휴일은 피크 시간대에서 제외되며, 하루 종일 비피크(반값) 요금이 적용됨
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Kimi API Platform 출처 링크를 현재 가격 페이지와 충전 및 요청 한도 페이지로 업데이트
## 12/26/26

### 추가됨
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode 목록의 Hy4 flash Free 이름을 Hy4.1 flash Free로 변경(여전히 한시적 무료, 내 데이터로 학습 안 함), 컨텍스트 창(context window) 추가: 최대 1M 토큰
- [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 무료 채팅 모델은 OpenCode 안에서만 작동하며 다른 앱에서는 쓸 수 없다는 내용 추가
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 무료 플랜이 있는 코딩 에이전트 Mistral Vibe 추가(제한된 코딩 세션, 수치 공개 안 됨; 옵트아웃하지 않으면 내 데이터를 학습에 사용), macOS, Linux, Windows 설치 단계 포함
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Amazon Q Developer를 무료 아님으로 이동: 신규 무료 가입이 5/15/26에 마감되었고, AWS는 이용자에게 Kiro를 안내함
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): Google Antigravity의 무료 모델을 Gemini Helium과 Gemini Hydrogen으로 업데이트하고, 무료 플랜 포함 항목에 Remote Agents와 병렬 백그라운드 에이전트 추가
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): 한시적 Devin 혜택 추가: 유료 ChatGPT 플랜 이용자에게 30일간 $200 클라우드 크레딧 제공, 카드 필요 없음(1/3/27까지 신청)
- [🔌 무료 모델 API](docs/06-free-apis.md): Groq API 호출 예제의 Windows PowerShell 버전 추가
- [🔌 무료 모델 API](docs/06-free-apis.md): 요청 한도에 걸렸을 때(429 오류) 대처법 추가: `retry-after` 헤더에 적힌 초만큼 기다린 뒤 다시 시도
- [🔐 비공개 무료 모델](docs/07-private-models.md): OpenCode의 무료 채팅 모델은 OpenCode에서만 작동하며, 다른 코딩 에이전트에는 유료 모델이나 Go가 필요하다는 참고 사항 추가
- [🔐 비공개 무료 모델](docs/07-private-models.md): 일부 무료 OpenCode 모델은 모델 개선에 내 데이터를 사용할 수 있으니, 고르기 전에 개인정보 보호 조건을 확인하라는 참고 사항 추가
- [💬 무료 채팅 앱](docs/03-chat-apps.md): 한국 정부가 지원하는 AI인 Modu AI(모두의 AI) 추가: 12/15/26부터 한국 국민에게 무료인 서비스 3종(A.ll, 톡톡박사, 이음큐브); 대화가 학습에 사용될 수 있지만 거부하거나 끌 수 있음
- [💬 무료 채팅 앱](docs/03-chat-apps.md): 채팅 앱 페이지에 Modu AI를 위한 "In Korea"(한국에서) 빠른 추천 추가
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Gemini 앱 무료 플랜에 Gemini 에이전트 추가: 12/14/26부터 미국, 캐나다, 호주, 한국의 18세 이상 개인 계정에 무료로 순차 적용
- [💬 무료 채팅 앱](docs/03-chat-apps.md): 무료 플랜에 Mac용 Gemini 앱의 컴퓨터 사용(computer use) 기능 추가: 12/15/26부터 미국, 인도, 일본, 한국의 18세 이상 개인 계정에 영어로 무료 순차 적용
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): Vercel AI Gateway에 raven-1 추가(사용 요금 없음): 에이전트 실행에 대해 예/아니요, 객관식, 점수 질문에 답하는 LangChain의 AI 에이전트 평가용 모델
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): Cloudflare Workers AI 항목에 Neuron의 뜻, 하루 무료 10,000 Neurons가 00:00 UTC에 초기화된다는 점, Workers Paid가 아니면 한도를 넘는 요청이 실패한다는 점 추가
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Duck.ai의 사용 한도 페이지 링크 추가, 이 페이지는 무료 사용에 일일 한도가 있음을 확인해 주지만 수치는 제시하지 않음
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Windows용 선택지로 OpenCode 단독 실행 파일 다운로드를 추가하고, Homebrew와 npm 대안은 macOS·Linux용으로 표시
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Junie Lite 종료일(12/31/26)을 명시한 JetBrains 게시글 링크 추가
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): macOS용 Ollama 한 줄 설치 명령 추가
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Z.ai의 GLM-5.4 추가(약 754B 파라미터, 1,048,576 토큰 컨텍스트, 일반 소비자용 하드웨어로는 어림없는 규모; 무료 다운로드, 상업적 이용 가능, 매출 $1B 초과 모델 호스팅 업체는 보안 검토 필요)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Recursive의 Flint 1.1 추가(코딩 에이전트 모델, 총 39.8B에 활성 파라미터 약 2.5B, 256K 컨텍스트, 24GB 다운로드, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Ricursive Intelligence의 Ripple-65B Preview 추가(에이전틱 코딩 모델, 최대 1M 토큰 컨텍스트, 39GB~46GB 다운로드, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Thinking Machines Lab의 Inkling 2 Small 추가(텍스트와 이미지 입력, 총 594B에 활성 파라미터 17B, 최대 1M 토큰 컨텍스트, 394GB~397GB 다운로드, Apache 2.0)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Windows와 Linux의 Clef 2 관련 릴리스 노트 링크 추가, Ollama 모델 페이지에는 아직 Mac 전용이라고 되어 있다는 참고 사항 포함
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): macOS, Windows, Linux용 LM Studio Discover 단축키 추가, 다운로드 권장 사항을 4비트에서 4비트 이상으로 변경, 4비트의 의미 설명
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): 현재 vLLM 릴리스를 v0.35.0에서 v0.36.0(12/25/26)으로 업데이트, DGX Spark 프리셋이 있는 Qwen4 MoE 지원 추가
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): llama.cpp의 Linux 한 줄 설치 명령 추가
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): LM Studio가 ARM에서도 실행된다는 내용 추가: Snapdragon X Elite의 Windows, ARM64의 Linux
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): tandem.cpp v0.7.3의 사전 빌드된 Windows 다운로드 추가(Linux는 여전히 소스에서 빌드)
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): 최신 Basalt 릴리스 v0.11.0 추가: 카드 1개에서 Mistral 5 Nano의 쓰기 속도가 약 40% 빨라졌고, 카드 2개로 Mistral 5 Nano와 Qwen4의 모든 레이어를 나눌 수 있음
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): NVIDIA Sync 앱이 이제 DGX Spark 시스템을 최대 8대까지 클러스터로 묶는다는 내용 추가(제품 페이지에는 아직 4대로 표시)
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): 로컬 모델로 Claude Code, Codex, OpenCode를 실행하는 DGX Spark 플레이북 추가, LM Studio 플레이북 링크 수정
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): 구매 섹션에 NVIDIA RTX Spark 소형 데스크톱(최대 128 GB 통합 메모리) 추가: ASUS, Dell, MSI는 판매 중이며 Acer, GIGABYTE, HP, Microsoft는 출시 예정
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Mac 사용자를 위한 Mac 페이지 안내 추가
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): Linux용 Lemonade 업그레이드 참고 사항 추가: ROCm의 vLLM이 이제 stable 채널을 기본으로 사용(약 10 GB 다운로드), 기존 번들을 유지하는 명령 포함
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): Ubuntu 26.04용 ROCm 설치 패키지 명령 추가
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): 가장 쉬운 llama.cpp 설치법 추가: Windows는 winget, Linux는 Homebrew, 그리고 모델 다운로드와 서버 시작을 한 번에 하는 명령
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): Ollama가 실제로 GPU를 쓰는지 확인하는 방법과, 앱·Windows·Linux에서 컨텍스트 길이를 설정하는 방법 추가
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): AMD의 자체 미니 PC Ryzen AI Halo 추가: 128 GB Ryzen AI Max+ 395 모델과 최대 192 GB Ryzen AI Max+ PRO 495 모델
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): AMD 드라이버와 ROCm 단계는 Windows와 Linux 전용이라는 참고 사항 추가, Mac 페이지 링크 포함
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Ollama v0.40.26의 새로운 점 추가: MLX 러너에서 Claude Code 응답 속도 향상, macOS 설치 스크립트 수정
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Splash 빠른 시작 모델을 `unsloth/Qwen3.8-27B-GGUF:UD-Q4_K_M`으로 변경하고, 데스크톱 앱, 브라우저 주소, 16GB와 24GB Mac용 추천 모델 링크 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): oMLX의 Homebrew 업그레이드 명령과 터미널이 필요 없는 `.dmg` 설치법 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): mlx-lm의 대형 모델 처리에는 macOS 15 이상이 필요하다는 내용 추가
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): 에이전트 코딩 작업에서 Qwen4-35B-A3B의 양자화 버전을 비교할 수 있는 Hugging Face의 Local LLM Leaderboard 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): `ollama launch` 추가: Windows, macOS, Linux에서 Ollama 모델로 Claude Code나 OpenCode를 시작하는 한 줄 방법, 코딩 도구에 필요한 64,000 토큰 컨텍스트 설정법 포함
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): `:cloud` 또는 `-cloud`로 끝나는 Ollama 모델 이름은 내 컴퓨터가 아니라 Ollama 서버에서 실행된다는 개인정보 보호 경고 추가
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): Ollama용 Claude Code 설정에 빈 `ANTHROPIC_API_KEY` 줄 추가(Bash와 PowerShell)
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): 웹 페이지가 로컬 서버를 호출하도록 허용하는 설정(CORS) 섹션 추가, Ollama, LM Studio, llama.cpp, vLLM의 기본값 포함; vLLM은 v0.32.0부터 다른 출처(origin)를 기본 차단하며, 이 버전에서 보안 권고 3건도 수정됨
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): Ollama의 MLX 런타임이 비활성 채팅을 디스크에 저장하는 동작에 관한 섹션 추가(24시간 보관, 파일 시스템의 최대 10%), Windows, macOS, Linux에서 끄는 단계 포함
- [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): Ollama v0.40.26이 MLX 러너에서 Claude Code 응답을 더 빠르게 한다는 참고 사항 추가
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): Qwen4-35B-A3B의 NVIDIA 서버 명령에 `-np 1`(한 번에 요청 1개) 추가, MTP가 NVIDIA 카드에서 서버를 중단시킬 수 있기 때문; 일부 이용자에게는 도움이 되었지만 전부는 아님
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): Qwen4-35B-A3B의 "Known llama.cpp problems"(알려진 llama.cpp 문제) 섹션 추가: 주로 MTP 사용 시 발생하는 CUDA 충돌, GB10에서 3비트 양자화 하나를 쓸 때 이미지에 대한 오답, 프롬프트 배치(batching)에 따라 달라지는 답변, 빌드와 백엔드 간의 더 큰 차이
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): 한 Strix Halo 이용자가 Vulkan과 MTP로 정확한 답을 얻은 설정(`GGML_VK_DISABLE_COOPMAT=1`) 추가, Linux와 Windows 명령 포함
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): AMD Ryzen AI Max+ 395에서 확인한 것과 같은 flash attention 경고에 대한 미해결 보고 링크 추가
- [🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](docs/16-privacy.md): OpenCode Zen 보관 세부 내용에 Muse Ember 1.1 Free 추가(30일 보관, 학습에 사용 안 함)
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Gemini app Free: History(기록)를 유지하면서 내 채팅의 학습 사용을 중단하는 방법 추가(웹, Android, iPhone), 18세 이상이면 이 학습이 기본으로 켜져 있음을 명시
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Amazon Q Developer Free tier: 신규 무료 계정은 5/15/26에 마감되었고 IDE 플러그인 지원은 4/30/27에 종료됨을 명시
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Claude Free: 모바일에서 학습을 끄는 단계 추가
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Mistral 5 Flash의 Artificial Analysis 점수 추가(37)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Muse Glimmer 1.5의 Artificial Analysis 점수 추가(31)
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Inkling 2 Mini의 Artificial Analysis 점수 추가(19)
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Claude Code용 Ollama 한 줄 명령 단축법과, 로컬 모델에는 64k 토큰 이상의 컨텍스트 창을 쓰라는 조언 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Claude Code와 Ollama 수동 설정에 빈 API 키 단계와, `/status`로 연결을 확인하는 방법 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): 로컬 모델 사용 후 Claude 플랜으로 돌아가는 방법 변경: 터미널을 닫고 새로 열기
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Claude Code와 OpenRouter 설정의 전체 Windows(PowerShell) 버전과 Fable 모델 설정 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Claude Code에서 OpenRouter를 쓰기 전에 `/logout`을 실행해야 하는 경우와 `/login`으로 다시 로그인하는 방법 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): OpenRouter의 GLM 5.3 (free)에 개인정보 보호 표시 추가: ✅ 학습 안 함
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Ollama로 Codex를 실행하는 방법 2가지 추가, 최소 64k 토큰의 컨텍스트 창을 쓰라는 조언 포함
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): macOS, Linux, Windows에서 Codex용 Groq 키를 설정하는 단계와 Windows의 Codex 설정 폴더 위치 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): gpt-oss-120b의 나머지 Groq 무료 한도 추가: 일일 100회 요청과 분당 8,000 토큰에 더해 분당 10회 요청, 일일 200,000 토큰
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Groq에 개인정보 보호 표시 추가: ✅ 학습 안 함, 단 오류 수정이나 오남용 확인을 위해 프롬프트가 최대 30일간 기록될 수 있음
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Codex가 사용할 수 있는 일부 기능을 Groq가 아직 지원하지 않는다는 경고 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): VS Code는 Copilot 플랜이나 GitHub 로그인 없이도 내 모델과 채팅할 수 있지만, 인라인 코드 제안에는 여전히 필요하다는 내용 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Copilot 에이전트 하니스에서 내 모델을 쓰기 위한 실험적 VS Code 설정 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): GitHub Copilot CLI에서 쓰는 모델은 도구 호출(tool calling)과 스트리밍을 지원해야 한다는 내용 추가
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): OpenCode 무료 모델에 대한 개인정보 보호 경고 추가: ❌ Big Pickle을 포함한 일부 모델은 내 데이터로 학습할 수 있음
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): VS Code에서 Kilo Code의 small model을 설정하는 위치, 설정하지 않으면 백그라운드 작업이 크레딧을 쓸 수 있다는 경고, Windows에서는 명령줄 설정 폴더가 다를 수 있다는 참고 사항 추가
- [🆓 Free LLM Models](README.md): JetBrains가 Junie Lite 종료 시점에 대해 두 가지 다른 답을 내놓는다는 참고 사항 추가: 제품 페이지는 12/31/26까지 유효하다고 하고, 문서는 무료 티어가 만료되지 않는다고 함
- [🆓 Free LLM Models](README.md): 첫 페이지 흐름도의 API 선택지에 개인정보 보호 표시 추가: Google AI Studio ❌(학습에 사용), OpenRouter(모델마다 다름)
- [🆓 Free LLM Models](README.md): 첫 페이지에 무료 모델 API 페이지로 연결되는 "Get a free API key for my script"(내 스크립트용 무료 API 키 받기) 바로가기 추가
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): 무료 아님 목록에 Google Jules 추가: Google이 12/31/26에 서비스를 종료하며 11/11/26 이후에는 읽기 전용이므로, 필요한 것은 그 전에 저장

### 변경됨
- [OpenCode 무료 모델](docs/05-opencode.md): SubQ Savant 1.4 Free는 더 이상 OpenCode에서 무료가 아님: 무료 제공 종료
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): OpenCode의 Hy4 flash Free 이름을 Hy4.1 flash Free로 변경
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): SubQ Savant 1.4 Free를 무료 아님으로 표시: OpenCode가 더 이상 무료 모델 목록에 올리지 않음
- [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md): OpenCode 개인정보 보호 참고 사항 업데이트: 무료 모델 11개 중 7개는 데이터 무보관(zero-retention)·학습 안 함 기본 정책의 예외
- [🔐 비공개 무료 모델](docs/07-private-models.md): OpenCode가 이제 Hy4 flash Free를 Hy4.1 flash Free로 표시한다고 명시(여전히 한시적 무료, 내 데이터로 학습 안 함)
- [🔐 비공개 무료 모델](docs/07-private-models.md): SubQ Savant 1.4 Free를 더 이상 무료 아님으로 표시: OpenCode의 모델 페이지에서 빠짐
- [🔐 비공개 무료 모델](docs/07-private-models.md): OpenRouter의 ScaleDown: Toolcall Fast를 더 이상 무료 아님으로 표시: 유료 버전만 남음
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): Vercel AI Gateway의 Arrow 2.5를 $0에서 유료 모델로 변경(입력 1M당 $4, 출력 토큰 1M당 $20), 월 $5 크레딧 한도 안에서만 무료
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): Vercel AI Gateway의 SubQ Snap 1.3을 $0에서 유료 모델로 변경(입력 토큰 1M당 $0.02), 월 $5 크레딧 한도 안에서만 무료
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): Vercel AI Gateway의 SubQ Savant 1.4를 $0에서 무료 아님으로 변경(입력 1M당 $0.05, 출력 토큰 1M당 $0.25, 구매한 크레딧 필요)
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Gemini 앱의 무료 Auto 모드 설명 변경: 이제 Gemini 4 Hydrogen이나 더 가벼운 모델 대신 Gemini Helium 또는 빠르고 가벼운 모델을 선택함
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Google AI Studio 예제 명령을 `gemini-4-hydrogen` 대신 `gemini-helium`(무료 티어에서 무료)을 쓰도록 변경, Google 문서 링크 포함
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Google AI Studio 설명을 "Google's strongest free model"(Google의 가장 강력한 무료 모델)에서 "Google's Gemini free tier"(Google의 Gemini 무료 티어)로 변경
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md): Duck.ai 개인정보 보호 인용문을 현재 문구로 업데이트, 도움말 페이지 링크 포함
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Nemotron 3.5 Decision 다운로드 크기를 7.2GB~8.9GB 범위로 변경(기존 7.2GB), 출처를 해당 모델의 Ollama 페이지로 지정
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): d3.1-nano 출처를 해당 모델의 Ollama 페이지로 변경
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): 현재 Ollama 릴리스를 v0.40.24에서 v0.40.26(12/23/26)으로 업데이트
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): 최신 LM Studio 릴리스를 0.4.32(12/19/26)로 업데이트
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): 최신 Ollama 릴리스를 v0.40.26(12/24/26)으로 업데이트
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): 최신 Lemonade Server 릴리스를 v2026.52.0(12/23/26)으로 업데이트
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Mac 엔진 버전 업데이트: Ollama v0.40.26(12/23/26), LM Studio 0.4.32(12/19/26), Splash 1.9.2(12/25/26), oMLX v0.8.9(12/23/26)
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): Splash로 Qwen4-35B-A3B를 실행하는 최소 메모리를 정정: 더 작은 `UD-Q2_K_XL` 버전이면 24GB가 아니라 16GB(`UD-Q4_K_M`은 여전히 24GB 필요)
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): LiteRT-LM의 16GB와 24GB Mac용 빌드 링크를, 해당 빌드를 나열한 모델 페이지로 교체
- [🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](docs/16-privacy.md): 데이터 무보관·학습 안 함 기본 정책의 예외인 OpenCode Zen 무료 모델 수를 12개 중 8개에서 11개 중 7개로 변경
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Gemini app Free: 내가 보낸 피드백은 여전히 학습에 사용될 수 있으며, History를 끈 상태에서는 2개월 채팅 보관이 적용됨을 명시
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): ChatGPT Free: 음성 모드에는 별도의 학습 설정이 있음을 명시
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): Kiro Free Tier: 옵트아웃 단계는 Kiro IDE용임을 명확히 함
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): DeepSeek V4.1 Flash 1214의 Artificial Analysis 점수를 38에서 40으로 변경
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Gemini 4 Hydrogen의 Artificial Analysis 점수를 50에서 51로 변경
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Nemotron 3.5 Super VL의 Artificial Analysis 점수를 14에서 13으로 변경
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Qwen4 Max의 Artificial Analysis 점수를 43에서 39로 변경
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Muse Wonder Full의 Artificial Analysis 점수를 50에서 46으로 변경

### 삭제됨
- [OpenCode 무료 모델](docs/05-opencode.md): 일부 OpenCode 무료 모델의 일일 상한에 관한 참고 사항 삭제: 이제 목록의 어떤 모델도 상한을 명시하지 않음
- [🛡️ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](docs/16-privacy.md): 개인정보 보호 페이지에 "How long do they keep it?"(얼마나 오래 보관할까?) 섹션 추가, 예시 포함: GroqCloud(기본적으로 보관 안 함, 오류나 오남용 의심 시 최대 30일 기록), Alibaba Cloud Model Studio(기본 최대 30일), Mistral Vibe(대화나 계정을 삭제할 때까지), Kiro Free Tier(오남용 감지를 위해 입력을 최대 60일)
- [🔧 개인정보 보호 설정: 학습 끄는 법](docs/17-privacy-settings.md): OpenCode Zen: 개인정보 보호를 위해 피해야 할 무료 모델 목록에서 SubQ Savant 1.4 Free 삭제
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Gemini 3.8 Flash의 Artificial Analysis 점수 삭제(기존 31), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Gemini 3.5 Flash-Lite의 Artificial Analysis 점수 삭제(기존 12), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Gemma 4 31B의 Artificial Analysis 점수 삭제(기존 4), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Gemma 4 26B A4B의 Artificial Analysis 점수 삭제(기존 4), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Gemma 4 12B의 Artificial Analysis 점수 삭제(기존 3.4), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): gpt-oss-120b의 Artificial Analysis 점수 삭제(기존 4), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Qwen3.8 27B의 Artificial Analysis 점수 삭제(기존 20), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): MiMo-V2.6-Flash의 Artificial Analysis 점수 삭제(기존 27), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): LFM3-1.7B의 Artificial Analysis 점수 삭제(기존 6), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Nemotron 3 Ultra의 Artificial Analysis 점수 삭제(기존 12), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Nemotron 3.5 Lightning의 Artificial Analysis 점수 삭제(기존 6), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Mistral Medium 3.5의 Artificial Analysis 점수 삭제(기존 4.6), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): Mistral Small 4의 Artificial Analysis 점수 삭제(기존 4.3), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): DeepSeek V4 Pro 0813의 Artificial Analysis 점수 삭제(기존 23.1), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): MiniMax-M3.1-Flash의 Artificial Analysis 점수 삭제(기존 29.1), 해당 페이지에 이제 N/A로 표시됨
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): MiniMax-M3의 Artificial Analysis 점수 삭제(기존 19), 해당 페이지에 이제 N/A로 표시됨

## 12/25/26

### 변경됨
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Fireworks AI 참고 사항을 더 이상 잘리지 않도록 줄임: 무료 추론 티어 없음, 1월 7일까지 Inkling 2 Small과 GLM-5.3-Flash 무료 파인튜닝(fine-tuning), DeepSeek V4.1 Flash 1214의 Flex 모드 캐시 입력 무료

## 12/24/26

### 추가됨
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): NVIDIA Nemotron-Labs Cascade-3-30B-A3B 추가(무료 오픈 웨이트, OpenMDW-1.1, 총 31.6B에 활성 파라미터 약 3B, 에이전틱 코딩(agentic coding)용으로 설계됨)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Loyal 6GB 추가(무료 오픈 웨이트, Apache 2.0, 단일 6.16GB 파일에 담긴 27B 삼진(ternary) 모델, 패치된 llama.cpp 빌드 필요)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): iOS용 Bionic 추가, LM Studio의 무료 아이폰/아이패드 앱으로 내 컴퓨터의 Bionic과 짝을 이뤄 원격 에이전트를 실행함
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Hugging Face의 에이전틱 하니스(agentic harness) 평가에서 Bionic의 결과 추가: 성능 공동 1위, 종합 2위, 공동 1위 6개 중 시행당 평균 비용이 가장 낮음
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Kimi 채팅 모델에 K3.2 Flash 추가(12/22/26 출시, 100만 토큰 컨텍스트, 멤버십 크레딧 사용)
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 Prime Intellect INTELLECT-4 추가(무료, 분당 20회·일일 50회 요청, 크레딧 10개 이상 구매 시 일일 1,000회; 프롬프트 학습에 사용 안 함, 보관 없음)
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter에 Particle-1 추가(무료): 분당 20회·일일 50회 요청, 크레딧 10개 이상 구매 시 일일 1000회. 무료 엔드포인트는 프롬프트를 학습에 사용할 수 있고 보관함
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): 참고 사항에 Qwen4-Max의 무료 사용량 추가(해외 배포판 기준 100만 토큰, 90일간 유효)

### 변경됨
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Mistral 5 Nano 항목 업데이트: 정확한 크기(총 95.2B, 활성 6.7B), 올바른 Hugging Face 모델 ID, 필요한 GPU(H100 또는 H200 1개), 연 매출 10억 달러 이상 조직에 적용되는 라이선스 제한
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Mistral 5 Nano 항목의 Mistral 5 발표일을 12/18/26에서 12/17/26으로 정정
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Kimi 모델 목록을 Instant, K2.8 Preview, K3, K3.1 Pro, K3.2 Flash로 업데이트, Instant를 제외한 전부 멤버십 크레딧 사용
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Claude Free 기본 모델을 Claude Sonnet 5.6으로 변경(12/21/26부터)
- [💬 무료 채팅 앱](docs/03-chat-apps.md): Gemini 앱 Free 모델 변경: Auto는 이제 Gemini Helium(12/18/26부터 순차 적용)과 더 가벼운 모델 중에서 선택하며, Tasks는 Gemini 4 Hydrogen 대신 Helium 사용
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter의 ScaleDown Toolcall Fast를 유료로 변경: 무료 버전은 현재 제공되지 않으며, 12/22/26 이후로는 어떤 제공업체도 제공하지 않음
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter의 INTELLECT-4(무료) 개인정보 보호 내용을 "학습에 사용 안 함, 보관 없음"에서 "프롬프트를 학습에 사용할 수 있고 보관함"으로 변경
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Mistral AI(La Plateforme) 업데이트: Free 플랜은 Vibe와 Studio만 지원하며 API 사용은 불가, API 키를 쓰려면 종량제(pay-as-you-go) 또는 Pro, Max, Team 플랜이 필요
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): Fireworks AI 업데이트: 여전히 무료 추론 티어 없음, 무료로 제공되는 것은 1월 7일까지의 Inkling 2 Small과 GLM-5.3-Flash 학습, 그리고 DeepSeek V4.1 Flash 1214의 Flex 모드 캐시 입력(그 외 입력은 반값, 출력은 정가)뿐
- [🚫 확인 결과 무료 아님](docs/19-not-free.md): HuggingChat 출처 링크 수정: 이제 무료 계정은 월별 Inference Providers 크레딧을 받지 못한다고 안내하는 Hugging Face 요금 페이지로 연결됨
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): Qwen4-Max의 Artificial Analysis 지능 지수를 43에서 39로, 작업당 비용을 약 $3.27에서 약 $3.65로 변경

### 삭제됨
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): Qwen4-Max 참고 사항 업데이트: 프리뷰 모델이 단종되어 이제 해당 ID가 100만 입력/출력 토큰당 $1.50/$4.50인 `qwen4-max`로 연결됨, 기존 월 $3 프리뷰 가격은 사라짐

## 12/22/26

### 추가됨
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): 내 컴퓨터에서 실행할 수 있는 오픈 웨이트 모델 목록에 Poolside의 Laguna XS 2.1 추가(무료, OpenMDW-1.1 라이선스, 256K 컨텍스트, RAM 36GB Mac에서 실행)

## 12/21/26

### 추가됨
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Meta의 Muse Glimmer 1.5 추가(무료 오픈 웨이트, Apache 2.0, Mac이나 소비자용 GPU 1개를 단 PC에서 실행되는 30B 밀집 멀티모달 모델)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Ai2의 MolmoWeb2 추가(무료 오픈 웨이트 브라우저 에이전트, 2B·4B·9B·27B 크기, Apache 2.0, Ollama와 Ai2의 Chrome 확장 프로그램으로 내 컴퓨터에서 실행)
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Nemotron 3.5 Decision 추가(NVIDIA, 8B, Ollama로 내 컴퓨터에서 무료 실행, 7.2GB 다운로드): 텍스트를 작성하는 대신 이용자가 제공한 답을 채점함
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): Clef 2 추가(Cloudflare, Apache 2.0, Ollama로 내 컴퓨터에서 무료 실행, 35GB 다운로드): 텍스트, JSON, 이미지용 결정 모델이며 Windows와 Linux에서는 Ollama 0.40.24 이상 필요
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): d3.1-nano 추가(Semantic Router Labs, 2.2B, Apache 2.0, Ollama로 내 컴퓨터에서 무료 실행, 2.6GB 다운로드): 텍스트와 이미지에 대한 객관식, 예/아니요, 평점 질문에 답함
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): LM Studio의 $0 Free 플랜에 로컬 모델을 실행할 수 있는 별도 에이전트 앱 Bionic이 포함되며, 웹 검색은 제한적이라는 참고 사항 추가

### 변경됨
모든 페이지를 다시 확인했고, 발견된 오류를 수정했습니다. 알아둘 만한 변경 사항:
- [🚀 빠른 시작: 5분 안에 무료 모델 사용하기](docs/01-quick-start.md), [🧑‍💻 무료 코딩 에이전트와 IDE](docs/04-coding-tools.md), [OpenCode 무료 모델](docs/05-opencode.md): OpenCode의 무료 모델은 무료 로그인(결제 카드 필요 없음)이 필요하며, 학습하지 않는다고 표시된 6개 중 2개는 요청을 보관함: SubQ Savant 1.4 Free는 오남용 확인을 위해 검토할 수 있고, Muse Ember 1.1 Free는 30일간 보관함.
- [🔌 무료 모델 API](docs/06-free-apis.md), [🔐 비공개 무료 모델](docs/07-private-models.md): Cerebras는 결제 수단이 필요한 1회성 $5 크레딧을 제공하며 활성화 후 30일이면 끝나고, OpenRouter의 무료 한도는 모든 무료 모델이 공유함.
- [🔀 라우터로 쓰는 무료 모델](docs/08-routers.md): OpenRouter의 무료 모델은 각각 고유한 학습 정책을 표시하며, 크레딧 10개를 구매하면 일일 한도가 1,000회 요청으로 늘어남.
- [💳 Claude Code, Codex, Copilot과 함께 무료 모델 쓰기](docs/09-with-paid-tools.md): Claude Code 설정에 Windows PowerShell 안내가 추가되었고, OpenRouter가 요금을 청구하지 않도록 모든 티어에 무료 모델을 지정했으며, 코딩 에이전트가 무료 한도를 얼마나 빨리 소진하는지에 대한 경고 추가.
- [🔒 내 컴퓨터에서 모델 실행하기](docs/10-run-locally.md): 제작사가 발표한 테스트 결과를 제작사 자체 결과로 표시했고, macOS용 Ollama 설치 단계를 따로 추가함.
- [🟩 NVIDIA GPU에서 모델 실행하기](docs/11-local-nvidia.md), [🟥 AMD에서 모델 실행하기](docs/12-local-amd.md), [🧰 내 도구에서 로컬 모델 사용하기](docs/14-local-tools.md): 빠진 단계 추가(소스 받기, 설치할 패키지, 백그라운드 Ollama 종료), HP ZBook 가격 업데이트.
- [🍎 Mac에서 Qwen4-35B-A3B 실행하기](mac/qwen4-35b-a3b/README.md): 설정 가이드, 참고 페이지, 블로그 시리즈가 단계, 다운로드 용량, 속도 면에서 서로 일치하도록 정리, 링크가 올바른 섹션으로 연결되도록 수정, 명령을 기본 셸인 zsh에 그대로 붙여 넣을 수 있게 안내 추가.
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): LMArena가 이름을 Arena로 바꿔서 페이지와 차트에 새 이름을 사용함.
- 코딩 도구, 무료 API, 라우터, 순위, 개인정보 보호 페이지의 차트를 수정된 데이터로 다시 그림.

## 12/20/26

### 추가됨
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): 새 엔진 4종 Strata, tandem.cpp, Basalt(NVIDIA Blackwell 전용), TokenWing 추가. 각 엔진마다 OS별 설치 단계와 실측 또는 공식 벤치마크 수치 포함.
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): KQuant 양자화(quantization) 참고 사항, oMLX 전문가 혼합(mixture-of-experts) 로딩 오류 수정 참고 사항, 새 Saetta 엔진 하위 섹션, Qwen4-35B-A3B의 모델 속도 및 4비트/FP8/BF16 정밀도 비교, "비용: 로컬 Mac 전기요금 대 클라우드 API" 섹션, "실전 예제: 콘텐츠 생성을 위한 로컬 모델 + Codex" 섹션 추가.
- [🏆 무료 모델은 얼마나 좋을까?](docs/18-rankings.md): GenTable 나란히 비교 도구 언급 추가.
- [🧰 내 도구에서 로컬 모델(local model) 사용하기](docs/14-local-tools.md): Magnitude 벤치마크 추적 도구 언급과 OpenFace BitTorrent 가중치 보존 아카이브 언급 추가.
- [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): Qwen4-Max와의 혼동을 막기 위한 참고 사항 추가.
- [🧪 이 목록은 어떻게 만들어지나요](docs/20-how-we-check.md): YouTube 채널 Jaevis Buildlog를 인용한 실측 후기 참고 사항 추가, 로컬 모델 관련 페이지 전반에서 공식 출처와 함께 활용.
- [📋 실행해 볼 만한 오픈 웨이트 모델](docs/10-run-locally.md): 새 모델 6종(Clover 2, SenseNova-Loop-9B, Ternary Bonsai 2.5 27B, Unlimited SVG, Mistral 5 Nano, Mistral 5 Flash) 항목 추가, 기존 여러 항목(Qwen4-35B-A3B, DeepSeek-V4.1-Flash-1214, Amazon Ergo, Inkling 2 Mini)에 벤치마크 참고 사항 추가.

### 변경됨
- 확인 주기: 3시간마다 한 섹션씩 다시 확인한다는 점을 명시.
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): M3 Ultra / DeepSeek R1 671B 수치의 출처를 접속할 수 없는 기존 출처에서 MacRumors 기사로 교체하고, 생성 속도를 약 17~18 tok/s로 정정.
- [한국어](ko/mac/qwen4-35b-a3b/README.md) 및 [중국어](zh/mac/qwen4-35b-a3b/README.md) Mac 가이드 페이지: 1~6절에서 영어로 남아 있던 페이지 제목을 각 언어로 번역하고, 관련 앵커 링크를 모두 수정.
- 한국어 및 중국어 Mac 가이드 페이지: 영어로 표시되던 링크 레이블을 번역.
- [🧰 내 도구에서 로컬 모델(local model) 사용하기](docs/14-local-tools.md) 및 [📊 AMD와 NVIDIA 미니 워크스테이션에서 Qwen4-35B-A3B 실행하기](docs/15-qwen4-on-pcs.md): Ollama, Claude Code, `llama-server` 명령의 Windows PowerShell 버전과 Docker 및 벤치마크 스크립트 명령의 Windows 안내를 추가.
- [Ryzen AI Max+ 395 벤치마크 결과](benchmarks/qwen4-35b-a3b/ryzen-ai-max-395-128gb-llama-bench.md): 원본 결과 표가 정렬된 상태로 보이도록 수정.
- [Mac에서 Qwen4-35B-A3B 실행하기 (24GB~128GB)](mac/qwen4-35b-a3b/README.md): 원본 영상의 YouTube 링크와 채널명(Drive Tech Odyssey)을 다시 추가.

## 12/19/26

### 추가됨
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): "두 번째 측정: 추론 강도(reasoning effort), 동시성, 긴 컨텍스트" 새 하위 섹션 추가. 추론 강도(reasoning effort) 디코드 수치, 샘플링 오버헤드, M5 Pro 64GB에서의 128K/265K 토큰 프리필 및 디코드 결과 포함.
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): `mac/qwen4-35b-a3b/` 참고 폴더 추가: 설정 스크립트, Hermes 에이전트 구성, 문제 해결 및 하드웨어 등급 문서, 단계별 블로그 안내, 그리고 이 가이드 자체의 M5 Pro 64GB 벤치마크 결과(공개 출처 수치와 구분해 이 가이드 자체 측정값으로 표시).
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): DGX Spark OEM 64GB 등급(약 $4,999) 추가 및 AMD Strix Halo와의 비교.
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): 비즈니스용 Ubuntu 노트북 추천 목록(Lenovo ThinkPad T14s Gen 7 AMD, HP ZBook Ultra G1a, Lenovo ThinkPad P14s, HP EliteBook X G2a)에 소음, 메모리 사양 추가, 그중 T14s에는 가격도 추가. ASUS ROG Flow Z13 및 HP ZBook Ultra G3a의 배터리 수명 수치 추가. Ryzen AI PRO 400 시리즈(HX PRO 470/450/440, Max+ PRO 395) 칩 사양 요약 추가.
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): Razer Blade 16, ThinkPad P16 Gen 3, Surface Laptop Ultra/N1X의 배터리 수명 수치 추가.
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): 하드웨어 구매 섹션에 Mac Studio 대 DGX Spark 대역폭 비교 및 프리필 속도 참고 사항 추가. MacBook Pro 14" M5 Max 배터리 수치 추가.

## 12/18/26

### 추가됨
- [🍎 Mac(Apple 실리콘)에서 모델 실행하기](docs/13-local-mac.md): 여러 Mac에 걸쳐 모델 하나를 실행하는 Thunderbolt 5 섹션 추가. Mac에서 Qwen4-35B-A3B를 실행하는 새 섹션 추가(설정, 32GB~128GB 메모리 등급, 대체 엔진, 문제 해결). "어떤 Mac을 사야 할까" 섹션 추가(Mac Studio M5 Max 및 M5 Ultra, MacBook Pro M5 Max).
- [🟩 NVIDIA GPU에서 모델 실행하기 (Windows, Linux, DGX Spark)](docs/11-local-nvidia.md): "어떤 하드웨어를 사야 할까" 섹션 추가(DGX Spark 및 OEM GB10 박스, RTX PRO 6000, RTX 5090 데스크톱 구성, DGX Station, RTX 5090 및 RTX PRO 5000 노트북, NVIDIA N1X).
- [🟥 AMD(Radeon, Ryzen AI)에서 모델 실행하기](docs/12-local-amd.md): "어떤 하드웨어를 사야 할까" 섹션 추가(AMD Ryzen AI Max+ 미니 PC, Strix Halo 노트북, 비즈니스용 Ubuntu 노트북 추천).
- M5 Pro 64GB Mac을 위한 원시 Qwen4-35B-A3B 벤치마크 결과 파일 추가(현재 `mac/qwen4-35b-a3b/benchmarks/` 아래에 위치). Mac 페이지에 이미 있는 엔진 비교 벤치마크(`benchmarks/qwen4-35b-a3b/`)와는 별도로 유지.
