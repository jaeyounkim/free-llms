[🏠 홈](../README.md) · [◀ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](16-privacy.md) · [무료 모델은 얼마나 좋을까? ▶](18-rankings.md)

# 🔧 개인정보 보호 설정: 학습 끄는 법

무료 서비스가 내 채팅을 학습에 사용하지 못하게 끄는 단계별 메뉴 안내와, 이미 학습하지 않는 서비스를 위한 추가 설정입니다.

> 📑 **이 페이지에서:** [🧭 시작 전에](#-시작-전에) · [🟡 옵트아웃하기 전까지는 학습에 사용: 학습 끄는 법](#-옵트아웃하기-전까지는-학습에-사용-학습-끄는-법) · [✅ 이미 학습 안 함: 더 강화하는 설정](#-이미-학습-안-함-더-강화하는-설정)

## 🧭 시작 전에

- **메뉴 이름**은 각 제공업체(provider)의 도움말 페이지에서 그대로 가져왔으며, 매주 한 번 다시 확인합니다.
  - 자주 바뀌므로, 메뉴가 없으면 출처 링크를 따라가세요.
- **🟡 서비스:** 아래 단계로 학습을 끌 수 있습니다.
- **✅ 서비스:** 이미 학습하지 않으며, 아래 단계는 이를 더 강화합니다.
- **❌ 서비스:** 끄는 스위치 자체가 없습니다. ✅나 🔒 옵션을 대신 쓰세요([표시 의미 보기](16-privacy.md)).

## 🟡 옵트아웃하기 전까지는 학습에 사용: 학습 끄는 법

### <img src="../images/logos/github.png" width="20" height="20" alt=""> [GitHub](https://github.com/): [GitHub Copilot Free](https://docs.github.com/en/copilot/get-started/plans)

- ⚙️ **기본값:** 4/24/26부터 Copilot Free의 상호작용은 옵트아웃하지 않는 한 AI 모델 학습에 사용될 수 있습니다.
- 🪜 **단계:**
  1. 오른쪽 위의 프로필 사진을 클릭하고 Copilot settings를 선택합니다.
  2. "Allow GitHub to use my data for AI model training"를 찾습니다.
  3. 드롭다운을 Disabled로 설정합니다.
- ⚠️ **그래도 적용되는 것:** 서비스 실행을 위해 코드는 여전히 처리됩니다. 이전에 설정한 옵트아웃은 유지됩니다.
- 📎 **출처:** [도움말 1](https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies) · [도움말 2](https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google](https://www.google.com/): Google Antigravity(IDE/CLI), 개인 Google 계정

- ⚙️ **기본값:** 내 상호작용은 Google 제품과 모델 개선에 사용되며 사람이 검토할 수 있습니다. 개인 계정의 토글 기본값은 문서에 명시되어 있지 않습니다(Not stated, 명시 안 됨).
- 🪜 **단계:**
  1. Settings를 열고 Account 섹션으로 이동합니다.
  2. "Enable Telemetry"를 끕니다.
  3. CLI에서는 "AI credits and feedback"을 열고 Enable Telemetry를 끕니다.
- ⚠️ **그래도 적용되는 것:** Google은 서비스 실행, 피드백 처리, Antigravity 안전 유지를 위해 여전히 내 데이터를 사용합니다. 일부 서드파티 모델은 텔레메트리가 켜져 있어야 하며 데이터를 30일간 보관합니다.
- 📎 **출처:** [도움말 1](https://antigravity.google/docs/settings/) · [도움말 2](https://antigravity.google/terms/)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [AWS](https://aws.amazon.com/): Amazon Q Developer 무료 티어(free tier)

- ⚙️ **기본값:** 5/15/26부터 무료 티어 신규 계정은 만들 수 없으며, IDE 플러그인 지원은 4/30/27에 종료됩니다. 기존 무료 티어 이용자의 경우, Amazon Q는 옵트아웃하지 않는 한 서비스 개선을 위해 내 콘텐츠를 수집합니다.
- 🪜 **단계:**
  1. VS Code: Settings에서 "Amazon Q: Share Content"를 검색해 선택 해제합니다(Workspace 탭을 쓴다면 거기서도).
  2. JetBrains: Settings > Tools > AWS > Amazon Q > Data sharing에서 "Share Amazon Q content with AWS"를 선택 해제합니다.
  3. Eclipse: Settings > Amazon Q에서 "Share Amazon Q content with AWS"를 선택 해제한 뒤 Apply합니다.
  4. Visual Studio: Tools > Options > AWS Toolkit > Amazon Q에서 "Share Amazon Q Content with AWS"를 False로 설정합니다.
- ⚠️ **그래도 적용되는 것:** 이 설정은 IDE별로 따로 적용되므로, 사용하는 모든 IDE에서 설정해야 합니다. 텔레메트리는 별도 설정입니다.
- 📎 **출처:** [도움말 1](https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/opt-out-IDE.html) · [도움말 2](https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/)

### <img src="../images/logos/aws.png" width="20" height="20" alt=""> [Amazon Kiro](https://kiro.dev/): Kiro(무료 티어)

- ⚙️ **기본값:** 무료 티어 이용자는 텔레메트리와 콘텐츠 수집이 기본적으로 켜져 있습니다.
- 🪜 **단계:**
  1. Kiro IDE에서 Settings를 열고 User 하위 탭을 선택합니다.
  2. Application > Telemetry and Content로 이동합니다.
  3. "Data Sharing and Prompt Logging: Content Collection for Service Improvement"를 체크 해제합니다.
  4. 선택: "Data Sharing and Prompt Logging: Usage Analytics And Performance Metrics"도 체크 해제합니다.
  5. Kiro CLI(Windows, macOS, Linux에서 명령 동일): 다음을 실행합니다: kiro-cli settings codeWhisperer.shareCodeWhispererContentWithAWS false
  6. CLI에서 선택: 다음을 실행합니다: kiro-cli settings telemetry.enabled false
- ⚠️ **그래도 적용되는 것:** 무료 티어 입력은 악용 탐지를 위해 최대 60일간 저장될 수 있습니다. 일부 서드파티 모델은 트래픽을 30일간 보관하며, 문제가 있다고 표시된 트래픽은 사람이 검토할 수 있습니다.
- 📎 **출처:** [도움말 1](https://kiro.dev/docs/privacy-and-security/data-protection/) · [도움말 2](https://kiro.dev/docs/reference/settings/) · [도움말 3](https://kiro.dev/cli/)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [SpaceX SI (xAI)](https://spacexsi.com): Grok Build(옛 Cursor), 무료 플랜

- ⚙️ **기본값:** Privacy Mode를 끄면 코드 데이터가 저장되어 학습에 사용될 수 있으며, 이 모드는 팀과 Enterprise에서만 기본으로 켜져 있습니다.
- 🪜 **단계:**
  1. Grok Build Settings를 엽니다(Cmd+Shift+J 또는 Ctrl+Shift+J).
  2. General로 이동합니다.
  3. Privacy Mode를 켭니다.
- ⚠️ **그래도 적용되는 것:** Privacy Mode를 켜도 위험 분류기(risk classifier)가 문제가 있다고 표시한 데이터는 여전히 저장할 수 있습니다.
- 📎 **출처:** [도움말 1](https://docs.grok.com/build/agents-window/help/security-and-privacy/privacy) · [도움말 2](https://cursor.com/data-use) · [도움말 3](https://cursor.com/security)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [OpenAI](https://openai.com): ChatGPT Free의 Codex

- ⚙️ **기본값:** Codex는 내 ChatGPT 데이터 제어(data controls) 설정을 그대로 따르며, Free 계정은 데이터 공유가 기본으로 켜져 있습니다.
- 🪜 **단계:**
  1. 웹에서 ChatGPT를 열고 프로필 메뉴 > Settings > Data controls로 이동합니다.
  2. "Improve the model for everyone"을 끕니다.
- ⚠️ **그래도 적용되는 것:** ChatGPT와 동일한 제한이 적용됩니다. 내가 평가(좋아요/싫어요)한 피드백은 여전히 학습에 사용될 수 있습니다.
- 📎 **출처:** [도움말](https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt)

### <img src="../images/logos/openai.png" width="20" height="20" alt=""> [OpenAI](https://openai.com): [ChatGPT Free](https://openai.com/chatgpt/pricing)

- ⚙️ **기본값:** ChatGPT Free에서는 모델 학습을 위한 데이터 공유가 기본으로 켜져 있습니다.
- 🪜 **단계:**
  1. 웹: 프로필 메뉴 > Settings > Data controls.
  2. "Improve the model for everyone"을 끕니다.
  3. iOS/Android: Home 탭이 보이면 먼저 선택합니다. 그다음 사이드바 > 프로필 아이콘 > Settings > Data controls.
  4. 로그아웃 상태: Settings에서 변경하면 해당 브라우저에 저장됩니다.
- ⚠️ **그래도 적용되는 것:** 좋아요/싫어요 피드백을 남기면 해당 대화 전체가 학습에 사용될 수 있습니다. 저장된 채팅은 삭제되지 않으며, Temporary Chats는 최대 30일간 보관됩니다. 음성 모드에는 별도의 학습 설정이 따로 있습니다.
- 📎 **출처:** [도움말](https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt)

### <img src="../images/logos/anthropic.png" width="20" height="20" alt=""> [Anthropic](https://www.anthropic.com/): [Claude Free](https://claude.com/pricing)

- ⚙️ **기본값:** 가입 시 또는 팝업에서 내 채팅이 Claude 학습에 도움이 될지 여부를 직접 선택합니다.
- 🪜 **단계:**
  1. 웹 또는 데스크톱: 내 이름을 클릭한 뒤 Settings > Privacy로 이동합니다.
  2. 모바일: 내 이름을 탭한 뒤 Settings > Privacy로 이동합니다.
  3. "Help Improve our AI models" 아래 토글을 끕니다.
- ⚠️ **그래도 적용되는 것:** 안전 문제로 표시된 채팅은 신뢰 및 안전(trust and safety) 목적으로 여전히 사용될 수 있습니다. 사용 정책(Usage Policy) 위반으로 표시된 채팅은 입력과 출력이 최대 2년간, 안전 분류 점수는 최대 7년간 보관됩니다. 보낸 피드백은 5년간 보관되며 학습에 사용될 수 있습니다.
- 📎 **출처:** [도움말 1](https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings) · [도움말 2](https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data) · [도움말 3](https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training) · [도움말 4](https://www.anthropic.com/news/updates-to-our-consumer-terms)

### <img src="../images/logos/google.png" width="20" height="20" alt=""> [Google](https://www.google.com/): [Gemini 앱 Free](https://gemini.google.com/)

- ⚙️ **기본값:** 18세 이상이면 Gemini History와, 내 채팅 텍스트 및 업로드 파일을 사용한 학습이 기본으로 켜져 있습니다.
- 🪜 **단계:**
  1. History는 유지하고 학습만 끄기, 웹: gemini.google.com에서 Settings > Gemini History를 열고 "Chat content including text & uploads"(텍스트와 업로드를 포함한 채팅 콘텐츠)를 체크 해제한 뒤 Turn off를 선택합니다.
  2. Android/iPhone 앱: Menu > Settings > "Data & privacy"(데이터 및 개인정보 보호) 아래 History를 탭하고, 같은 항목을 체크 해제한 뒤 Turn off를 선택합니다.
  3. 또는 History를 완전히 끄기(웹): Settings > Gemini History에서 On을 클릭한 뒤 Turn off(또는 Turn off and delete history)를 선택합니다.
- ⚠️ **그래도 적용되는 것:** History를 끄고 피드백을 보내지 않으면, Google은 이후 채팅을 학습에 사용하지 않습니다. Temporary chats(임시 채팅)도 학습에 사용하지 않습니다. 보낸 피드백은 여전히 학습에 사용될 수 있습니다. History를 꺼도 채팅은 여전히 약 2개월간 저장되며, Google은 응답과 보호를 위해 사람 검토자를 포함해 채팅을 사용합니다. 사람이 검토한 채팅은 최대 3년간 보관됩니다.
- 📎 **출처:** [도움말 1](https://support.google.com/gemini/answer/13278892) · [도움말 2](https://support.google.com/gemini/answer/13594961)

### <img src="../images/logos/xai.png" width="20" height="20" alt=""> [SpaceX SI (xAI)](https://spacexsi.com): [Grok Free](https://grok.com/)

- ⚙️ **기본값:** 직접 끄지 않는 한 Grok은 내 콘텐츠를 학습에 사용할 수 있습니다.
- 🪜 **단계:**
  1. Grok.com: Settings > Data에서 "Improve the Model"을 끕니다.
  2. 모바일 앱: Settings > Data Controls에서 "Improve the model"을 끕니다.
  3. 또는 한 번의 채팅만 보호하려면 Private Chat(오른쪽 위 유령 아이콘)을 사용합니다.
- ⚠️ **그래도 적용되는 것:** 옵트아웃은 새 채팅에만 적용됩니다. 보낸 피드백은 여전히 사용될 수 있고, 승인된 직원이 채팅을 검토할 수 있습니다.
- 📎 **출처:** [도움말](https://spacexsi.com/legal/faq)

### <img src="../images/logos/deepseek.png" width="20" height="20" alt=""> [DeepSeek](https://www.deepseek.com/): DeepSeek Chat

- ⚙️ **기본값:** 직접 끄지 않는 한 비식별화된 입력과 출력이 서비스 개선에 사용될 수 있습니다.
- 🪜 **단계:**
  1. DeepSeek 설정에서 "Improve the model for everyone"을 끕니다.
  2. 또는 privacy@deepseek.com에 이메일을 보내 학습 옵트아웃 권리를 행사합니다.
- ⚠️ **그래도 적용되는 것:** 채팅은 여전히 중화인민공화국(People's Republic of China)에 저장되며, 계정을 유지하는 동안 보관됩니다.
- 📎 **출처:** [도움말 1](https://cdn.deepseek.com/policies/en-US/deepseek-terms-of-use.html) · [도움말 2](https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html)

### <img src="../images/logos/moonshot.png" width="20" height="20" alt=""> [Moonshot AI](https://www.moonshot.ai/): Kimi(kimi.com)

- ⚙️ **기본값:** Kimi는 비식별화된 채팅을 모델 학습에 사용할 수 있으며, 앱 내 스위치는 없습니다.
- 🪜 **단계:**
  1. 고객 지원(support@moonshot.cn)에 이메일을 보내 모델 학습 옵트아웃을 요청합니다.
  2. 본인 확인 절차를 거치면 1~5 영업일 안에 옵트아웃이 등록됩니다.
- ⚠️ **그래도 적용되는 것:** 옵트아웃은 계정 전체에만 적용되며, 채팅이나 파일 단위로는 적용되지 않습니다. 등록되면 과거와 새 채팅 모두 학습에서 제외됩니다.
- 📎 **출처:** [도움말](https://www.kimi.com/en/help/others/data-usage)

### <img src="../images/logos/mistral.png" width="20" height="20" alt=""> [Mistral AI](https://mistral.ai/): Mistral Vibe(옛 Le Chat) 무료 플랜

- ⚙️ **기본값:** Vibe 이용자는 기본적으로 학습 옵트아웃 상태가 아닙니다.
- 🪜 **단계:**
  1. Admin panel을 열고 Manage 섹션에서 Vibe를 선택합니다.
  2. Privacy 아래 "Allow your interactions to be used to train our models"를 끕니다.
  3. 모바일: Settings > Data & Account Controls에서 "Enable data sharing"을 선택 해제합니다.
  4. API: Admin panel > Privacy에서 "Anonymous improvement data" 토글을 끕니다.
- ⚠️ **그래도 적용되는 것:** Vibe 토글과 API 토글은 서로 별개이므로, 하나를 꺼도 다른 하나는 꺼지지 않습니다.
- 📎 **출처:** [도움말](https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training)

### <img src="../images/logos/perplexity.png" width="20" height="20" alt=""> Perplexity: Perplexity Free

- ⚙️ **기본값:** Free 이용자는 AI Data Retention이 기본으로 켜져 있습니다.
- 🪜 **단계:**
  1. Settings를 열고 Preferences 페이지로 이동합니다.
  2. Artificial Intelligence 아래에서 AI data retention 토글을 찾습니다.
  3. 끕니다.
- ⚠️ **그래도 적용되는 것:** 옵트아웃 이후 데이터만 적용되며, 이전 학습 데이터는 제거할 수 없습니다. 서비스 운영, 법적 준수, 제품 개선을 위해 데이터가 여전히 처리될 수 있습니다.
- 📎 **출처:** [도움말](https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api): Z.ai Chat(소비자용 서비스, GLM 모델)

- ⚙️ **기본값:** Z.ai는 비식별화된 채팅과 파일을 제품 개선과 모델 학습에 사용할 수 있습니다.
- 🪜 **단계:**
  1. Z.ai 설정에서 옵트아웃합니다(정책에 설정 이름이 명시되어 있지 않습니다).
  2. 또는 user_feedback@z.ai로 이메일을 보내 옵트아웃합니다.
- ⚠️ **그래도 적용되는 것:** 옵트아웃을 해도 서비스 이용에는 영향이 없습니다. 과거 데이터가 삭제되는지는 정책에 명시되어 있지 않습니다(Not stated, 명시 안 됨).
- 📎 **출처:** [도움말](https://docs.z.ai/legal-agreement/privacy-policy)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/): OpenRouter 무료 모델

- ⚙️ **기본값:** 데이터 수집이 기본으로 "allow"로 설정되어 있어, 무료 모델이 데이터를 저장하고 학습에 사용할 수 있는 제공업체로 라우팅될 수 있습니다.
- 🪜 **단계:**
  1. Privacy settings(openrouter.ai/settings/privacy)를 엽니다. 무료 모델과 유료 모델은 설정이 따로입니다.
  2. 내 데이터를 학습에 사용할 수 있는 제공업체를 끕니다.
  3. 또는 개별 요청에 provider.data_collection: "deny"를 추가합니다.
- ⚠️ **그래도 적용되는 것:** 많은 무료 모델이 학습하는 제공업체를 통해서만 제공되므로, 이를 끄면 작동하지 않을 수 있습니다. 정책이 명시 안 됨(Not stated)인 제공업체는 저장하고 학습하는 것으로 간주됩니다.
- 📎 **출처:** [도움말 1](https://openrouter.ai/docs/guides/routing/provider-selection) · [도움말 2](https://openrouter.ai/docs/guides/privacy/provider-logging)

### <img src="../images/logos/vercel.png" width="20" height="20" alt=""> [Vercel](https://vercel.com/): AI Gateway 무료 티어(0원 모델)

- ⚙️ **기본값:** Gateway는 기본적으로 프롬프트 학습 여부로 제공업체를 걸러내지 않습니다.
- 🪜 **단계:**
  1. 각 요청의 providerOptions.gateway에 disallowPromptTraining: true를 추가합니다.
  2. 어떤 플랜에서든 추가 비용 없이 적용됩니다.
- ⚠️ **그래도 적용되는 것:** 팀 전체 제한과 ZDR(제로 데이터 보관)은 유료 플랜, 구매한 크레딧(무료 크레딧은 해당 안 됨), 또는 활성 상태의 Token Pass가 필요합니다. 학습 안 함 설정은 내 제공업체 키(BYOK)를 사용하는 요청에는 적용되지 않습니다. 어떤 모델에 조건을 충족하는 제공업체가 없으면 요청은 실패합니다. 짧게 유지되는 제공업체 프롬프트 캐시는 보관(retention)에 해당하지 않습니다.
- 📎 **출처:** [도움말 1](https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training) · [도움말 2](https://vercel.com/docs/ai-gateway/security-and-compliance/zdr)

## ✅ 이미 학습 안 함: 더 강화하는 설정

### <img src="../images/logos/opencode.png" width="20" height="20" alt=""> [OpenCode](https://opencode.ai/): OpenCode Zen(Console)

- ⚙️ **기본값:** 대부분의 모델은 제로 데이터 보관(zero data retention)과 학습 안 함(No training)을 적용하지만, 일부 무료 모델은 예외입니다.
- 🪜 **단계:**
  1. 무료 모델을 고르기 전에 Zen 모델 페이지의 Privacy 목록을 확인합니다.
  2. 데이터 보관이나 사용을 원하지 않는다면 Crux-Alpha Free(체험 전용, 개인정보나 기밀 데이터 입력 금지, 미국에서는 사용 불가), Big Pickle, Tidepool Alpha Free, Iceman Free, Flint 1.1 Free, Muse Ember 1.1 Free, Nemotron 3.5 Lightning Free, Nemotron 3.5 Super VL Free는 피합니다. DeepSeek V4.1 Flash 1214 Free와 Hy4.1 flash Free는 제로 보관 및 학습 안 함으로 표시되어 있습니다.
  3. 무료 모델을 숨기려면 서버에 OPENCODE_DISABLE_FREE_MODELS=1을 설정하거나 다음을 실행합니다: opencode service set env OPENCODE_DISABLE_FREE_MODELS 1
- ⚠️ **그래도 적용되는 것:** 예외 모델들은 데이터를 보관(예: 30일)하거나 모델 개선에 사용할 수 있습니다. 유료 제로 보관 모델도 여전히 모델 제공업체를 거칩니다.
- 📎 **출처:** [도움말 1](https://opencode.ai/docs/console/models/) · [도움말 2](https://opencode.ai/docs/models/)

### <img src="../images/logos/jetbrains.png" width="20" height="20" alt=""> [JetBrains](https://www.jetbrains.com/): JetBrains AI / Junie(IDE 데이터 공유)

- ⚙️ **기본값:** 비상업용 라이선스에서만 상세한 코드 관련 데이터 수집이 기본으로 켜져 있고, 다른 라이선스는 꺼져 있습니다.
- 🪜 **단계:**
  1. IDE에서 Settings / Appearance & Behavior / System Settings / Data Sharing을 엽니다.
  2. "Send detailed code-related data"를 선택 해제합니다.
  3. 사용하는 모든 IDE와 모든 기기에서 반복합니다.
- ⚠️ **그래도 적용되는 것:** 이 설정은 IDE별, 기기별로 따로 적용됩니다. 켜져 있으면 Mellum 같은 JetBrains 모델 학습에 사용될 수 있습니다.
- 📎 **출처:** [도움말](https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/)

### <img src="../images/logos/microsoft.png" width="20" height="20" alt=""> [Microsoft](https://www.microsoft.com/): Microsoft Copilot(무료 앱)

- ⚙️ **기본값:** 새 Copilot 앱(copilot.com과 8/18/26부터 업데이트된 앱)은 내 채팅이나 파일을 파운데이션 모델 학습에 사용하지 않습니다.
- 🪜 **단계:**
  1. copilot.com을 사용하거나 Copilot 앱을 새 버전으로 업데이트합니다.
  2. 선택: Settings > Personalization에서 "Saved memories"를 끄고(Manage > Delete all memories), "Allow ads personalization"도 끕니다.
  3. 아직 업데이트하지 않은 예전 앱: Copilot의 개인정보 설정에서 대화와 음성 활동에 대한 모델 학습을 옵트아웃합니다.
- ⚠️ **그래도 적용되는 것:** 삭제하기 전까지 채팅은 활동 기록(activity history)에 계속 저장됩니다. 예전 앱 버전은 제외 국가와 계정 유형 외에서는 기본적으로 학습에 사용합니다.
- 📎 **출처:** [도움말 1](https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history) · [도움말 2](https://support.microsoft.com/en-us/privacy/microsoft-copilot/privacy-controls) · [도움말 3](https://support.microsoft.com/en-us/microsoft-copilot/privacy-faq-for-microsoft-copilot)

### <img src="../images/logos/duckduckgo.png" width="20" height="20" alt=""> [DuckDuckGo](https://duckduckgo.com/): Duck.ai

- ⚙️ **기본값:** 최근 채팅은 내 기기에만 저장되고, DuckDuckGo는 내 IP 주소를 제거하며, 모델 제공업체들은 학습 안 함(No training)에 동의합니다.
- 🪜 **단계:**
  1. Duck.ai 설정에서 언제든 chat history를 끌 수 있습니다.
  2. 저장된 채팅을 삭제하려면 Duck.ai 안의 Fire Button을 사용합니다(브라우저 전체의 Fire Button은 기본적으로 이를 지우지 않습니다).
  3. 채팅 동기화를 원하지 않으면 Sync & Backup을 꺼진 상태로 둡니다.
- ⚠️ **그래도 적용되는 것:** 직접 공유를 선택한 피드백은 저장되고 검토됩니다. 법적으로 요구되거나 악성 사용에 대응하기 위해 채팅이 보관될 수 있습니다.
- 📎 **출처:** [도움말 1](https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy) · [도움말 2](https://duckduckgo.com/duckduckgo-help-pages/duckai/recent-chats)

### <img src="../images/logos/groq.png" width="20" height="20" alt=""> [Groq](https://groq.com/): [GroqCloud API](https://console.groq.com/docs/overview)

- ⚙️ **기본값:** Groq는 기본적으로 프롬프트를 보관하지 않지만, 로그는 문제 해결이나 악용 확인을 위해 최대 30일간 보관될 수 있습니다.
- 🪜 **단계:**
  1. GroqCloud settings(console.groq.com/settings/data-controls)에서 Data Controls를 엽니다.
  2. 전체 기능 또는 기능별로 Zero Data Retention을 활성화합니다.
- ⚠️ **그래도 적용되는 것:** 배치 파일은 30일간, 파인튜닝 데이터는 직접 삭제할 때까지 보관됩니다.
- 📎 **출처:** [도움말](https://console.groq.com/docs/your-data)

### <img src="../images/logos/cerebras.png" width="20" height="20" alt=""> [Cerebras](https://www.cerebras.ai): Cerebras Inference(무료 체험판과 유료)

- ⚙️ **기본값:** Cerebras는 입력과 출력을 보관하지 않으므로 별도 설정이 필요 없습니다.
- 🪜 **단계:**
  1. 별도 조치 필요 없음: 추론 입력과 출력은 보관되지 않습니다.
- ⚠️ **그래도 적용되는 것:** 계정과 결제 데이터는 개인정보 처리방침(privacy policy)에 따라 여전히 수집됩니다.
- 📎 **출처:** [도움말 1](https://www.cerebras.ai/privacy-policy) · [도움말 2](https://www.cerebras.ai/cloud)

### <img src="../images/logos/scaleway.png" width="20" height="20" alt=""> [Scaleway](https://www.scaleway.com/): Scaleway Generative APIs

- ⚙️ **기본값:** 제로 데이터 보관이 기본으로 적용되며, 내 데이터는 학습에 사용되지 않습니다.
- 🪜 **단계:**
  1. 프롬프트와 응답에는 별도 조치가 필요 없습니다.
  2. 오류나 악용 요청이 저장되는 것을 원하지 않으면 Dedicated Deployments를 사용합니다.
  3. 데이터 관련 요청은 계정의 개인정보 섹션이나 privacy@scaleway.com을 이용합니다.
- ⚠️ **그래도 적용되는 것:** 익명화된 사용 메타데이터는 최대 6개월간 보관되며, 캐싱은 끌 수 없습니다. Serverless에서는 악용이나 오류 요청이 최대 2주간 저장될 수 있습니다.
- 📎 **출처:** [도움말](https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/)

### <img src="../images/logos/zai.png" width="20" height="20" alt=""> [Z.ai](https://z.ai/model-api): Z.ai API 플랫폼(Business/API Services)

- ⚙️ **기본값:** API 콘텐츠는 악용, 안전, 또는 직접 보낸 피드백을 제외하고는 학습에 사용되지 않습니다.
- 🪜 **단계:**
  1. API에는 별도 조치가 필요 없습니다.
  2. ZCode에서는 Optimization Program이 기본으로 꺼져 있으며, 철회하려면 Settings - General에서 Optimization Program을 끕니다.
- ⚠️ **그래도 적용되는 것:** 콘텐츠는 악용 및 안전 점검, 그리고 직접 보낸 피드백이나 문제 해결에는 여전히 사용될 수 있습니다.
- 📎 **출처:** [도움말 1](https://docs.z.ai/legal-agreement/privacy-policy) · [도움말 2](https://zcode.z.ai/en/privacy)

### <img src="../images/logos/alibaba-cloud.png" width="20" height="20" alt=""> [Alibaba Cloud](https://www.alibabacloud.com/): Model Studio(싱가포르 리전, API)

- ⚙️ **기본값:** 프롬프트와 응답은 최대 30일간 보관되며, 내 허가 없이는 학습에 사용되지 않습니다.
- 🪜 **단계:**
  1. 기업 고객은 계정 담당자에게 Zero Data Retention을 요청할 수 있습니다.
  2. ZDR은 워크스페이스별로 설정됩니다.
- ⚠️ **그래도 적용되는 것:** ZDR은 24시간 암호화 캐시를 유지하며, 서드파티 모델이나 상태 유지(stateful) 기능은 포함하지 않고, 콘텐츠 보안 검토를 끄지도 않습니다. 법률이나 보안상 필요하면 더 오래 보관될 수 있습니다.
- 📎 **출처:** [도움말](https://www.alibabacloud.com/help/en/model-studio/data-retention-policy)

### <img src="../images/logos/openrouter.png" width="20" height="20" alt=""> [OpenRouter](https://openrouter.ai/): OpenRouter(모든 모델)

- ⚙️ **기본값:** 로깅을 켜지 않는 한 OpenRouter 자체는 내 프롬프트를 저장하지 않지만, ZDR 라우팅은 기본으로 꺼져 있습니다.
- 🪜 **단계:**
  1. Privacy settings(openrouter.ai/settings/privacy)를 엽니다.
  2. 전체 또는 모델 그룹별(Anthropic, OpenAI, Google, SpaceXSI, All other models)로 Zero Data Retention을 켭니다.
  3. Google과 All other models는 "Allow Safety Retention" 대신 "ZDR only"를 선택합니다.
  4. 또는 개별 요청에 zdr: true를 추가합니다.
- ⚠️ **그래도 적용되는 것:** ZDR은 웹 검색 같은 플러그인이나 도구에는 적용되지 않습니다. 셀프서브 계정은 기본적으로 Allow Safety Retention 상태입니다.
- 📎 **출처:** [도움말 1](https://openrouter.ai/docs/guides/features/zdr) · [도움말 2](https://openrouter.ai/docs/guides/privacy/provider-logging)

### <img src="../images/logos/cloudflare.png" width="20" height="20" alt=""> [Cloudflare](https://www.cloudflare.com/): Workers AI

- ⚙️ **기본값:** Workers AI는 내 데이터를 학습에 사용하지 않고 표준 추론에서는 데이터를 보관하지 않지만, AI Gateway 로그는 기본으로 켜져 있습니다.
- 🪜 **단계:**
  1. 대시보드에서 AI Gateway > Settings로 이동해 내 게이트웨이를 선택합니다.
  2. Logs 설정을 바꿔 로깅을 끕니다.
  3. 또는 요청마다 cf-aig-collect-log: false 헤더를 보냅니다.
- ⚠️ **그래도 적용되는 것:** R2, KV, Gateway 캐싱, 배치 같은 상태 유지(stateful) 기능은 데이터를 저장합니다. Unified Billing 요청은 항상 로깅됩니다(메타데이터만).
- 📎 **출처:** [도움말 1](https://developers.cloudflare.com/workers-ai/platform/data-usage/) · [도움말 2](https://developers.cloudflare.com/ai-gateway/observability/logging/)

## 📚 출처

이 섹션이 인용하는 모든 공개 페이지, 직접 열어 확인함:

1. <https://github.com/>
2. <https://docs.github.com/en/copilot/get-started/plans>
3. <https://docs.github.com/en/copilot/how-tos/manage-your-account/manage-policies>
4. <https://github.blog/news-insights/company-news/updates-to-github-copilot-interaction-data-usage-policy/>
5. <https://www.google.com/>
6. <https://antigravity.google/docs/settings/>
7. <https://antigravity.google/terms/>
8. <https://aws.amazon.com/>
9. <https://docs.aws.amazon.com/amazonq/latest/qdeveloper-ug/opt-out-IDE.html>
10. <https://aws.amazon.com/blogs/devops/amazon-q-developer-end-of-support-announcement/>
11. <https://kiro.dev/>
12. <https://kiro.dev/docs/privacy-and-security/data-protection/>
13. <https://kiro.dev/docs/reference/settings/>
14. <https://kiro.dev/cli/>
15. <https://spacexsi.com>
16. <https://docs.grok.com/build/agents-window/help/security-and-privacy/privacy>
17. <https://cursor.com/data-use>
18. <https://cursor.com/security>
19. <https://openai.com>
20. <https://help.openai.com/en/articles/7730893-data-controls-in-chatgpt>
21. <https://openai.com/chatgpt/pricing>
22. <https://www.anthropic.com/>
23. <https://claude.com/pricing>
24. <https://privacy.claude.com/en/articles/12109829-how-do-i-change-my-model-improvement-privacy-settings>
25. <https://privacy.claude.com/en/articles/10023548-how-long-do-you-store-my-data>
26. <https://privacy.claude.com/en/articles/10023580-is-my-data-used-for-model-training>
27. <https://www.anthropic.com/news/updates-to-our-consumer-terms>
28. <https://gemini.google.com/>
29. <https://support.google.com/gemini/answer/13278892>
30. <https://support.google.com/gemini/answer/13594961>
31. <https://grok.com/>
32. <https://spacexsi.com/legal/faq>
33. <https://www.deepseek.com/>
34. <https://cdn.deepseek.com/policies/en-US/deepseek-terms-of-use.html>
35. <https://cdn.deepseek.com/policies/en-US/deepseek-privacy-policy.html>
36. <https://www.moonshot.ai/>
37. <https://www.kimi.com/en/help/others/data-usage>
38. <https://mistral.ai/>
39. <https://help.mistral.ai/en/articles/455207-can-i-opt-out-of-my-input-or-output-data-being-used-for-training>
40. <https://www.perplexity.ai/help-center/en/articles/11564572-data-collection-at-perplexity>
41. <https://z.ai/model-api>
42. <https://docs.z.ai/legal-agreement/privacy-policy>
43. <https://openrouter.ai/>
44. <https://openrouter.ai/docs/guides/routing/provider-selection>
45. <https://openrouter.ai/docs/guides/privacy/provider-logging>
46. <https://vercel.com/>
47. <https://vercel.com/docs/ai-gateway/security-and-compliance/disallow-prompt-training>
48. <https://vercel.com/docs/ai-gateway/security-and-compliance/zdr>
49. <https://opencode.ai/>
50. <https://opencode.ai/docs/console/models/>
51. <https://opencode.ai/docs/models/>
52. <https://www.jetbrains.com/>
53. <https://www.jetbrains.com/legal/docs/terms/product_data_collection_faq/>
54. <https://www.microsoft.com/>
55. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/activity-history>
56. <https://support.microsoft.com/en-us/privacy/microsoft-copilot/privacy-controls>
57. <https://support.microsoft.com/en-us/microsoft-copilot/privacy-faq-for-microsoft-copilot>
58. <https://duckduckgo.com/>
59. <https://duckduckgo.com/duckduckgo-help-pages/duckai/ai-chat-privacy>
60. <https://duckduckgo.com/duckduckgo-help-pages/duckai/recent-chats>
61. <https://groq.com/>
62. <https://console.groq.com/docs/overview>
63. <https://console.groq.com/docs/your-data>
64. <https://www.cerebras.ai>
65. <https://www.cerebras.ai/privacy-policy>
66. <https://www.cerebras.ai/cloud>
67. <https://www.scaleway.com/>
68. <https://www.scaleway.com/en/docs/generative-apis/security/data-privacy/>
69. <https://zcode.z.ai/en/privacy>
70. <https://www.alibabacloud.com/>
71. <https://www.alibabacloud.com/help/en/model-studio/data-retention-policy>
72. <https://openrouter.ai/docs/guides/features/zdr>
73. <https://www.cloudflare.com/>
74. <https://developers.cloudflare.com/workers-ai/platform/data-usage/>
75. <https://developers.cloudflare.com/ai-gateway/observability/logging/>

---

[🏠 홈](../README.md) · [◀ 개인정보 보호: 내 데이터를 믿고 맡길 수 있을까요?](16-privacy.md) · [무료 모델은 얼마나 좋을까? ▶](18-rankings.md)

<sub>최종 업데이트 1/2/27. 공개 출처만 사용합니다.</sub>
