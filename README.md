# Codex Marketing Skills

## 한국어

Codex에서 바로 사용할 수 있도록 정리한 마케팅 스킬 번들입니다. 원본은 Corey Haines의 [MarketingSkills](https://github.com/coreyhaines31/marketingskills)이며, 이 저장소는 Codex용 설치 구조, `agents/openai.yaml` 메타데이터, 설치 스크립트, 한국어/영어 안내 문서를 추가한 버전입니다.

### 포함된 것

- 41개 Codex 스킬: 제품 마케팅, 카피라이팅, CRO, SEO, 광고, 분석, 이메일, 가격 전략, 런칭, 리텐션, 추천 프로그램 등
- 각 스킬의 `SKILL.md`와 필요한 `references/`
- Codex UI가 읽을 수 있는 `agents/openai.yaml`
- 일부 스킬에서 참조하는 `tools/` 통합 가이드
- Codex가 이 저장소를 열었을 때 설치 방법을 이해하도록 돕는 `AGENTS.md`

### 설치

터미널에서:

```bash
git clone https://github.com/Takinggg/codex-marketing-skills.git
cd codex-marketing-skills
./scripts/install-all.sh
```

이미 설치된 스킬까지 덮어쓰고 업데이트하려면:

```bash
./scripts/install-all.sh --force
```

설치 후 Codex를 다시 시작하세요. Codex는 시작할 때 스킬 목록을 다시 읽습니다.

기본 설치 위치:

- 스킬: `${CODEX_HOME:-$HOME/.codex}/skills`
- 도구 참조 문서: `${CODEX_HOME:-$HOME/.codex}/tools`

### Codex에게 설치를 부탁하는 문장

이 저장소를 Codex에서 열고 이렇게 요청하면 됩니다:

```text
Install this repository for Codex. Follow AGENTS.md and run ./scripts/install-all.sh.
```

기존 설치를 업데이트하려면:

```text
Update my installed marketing skills from this repository. Follow AGENTS.md and run ./scripts/install-all.sh --force.
```

### 추천 사용 순서

먼저 `$product-marketing`을 사용하세요. 이 스킬은 제품, 고객, 포지셔닝, 메시지, 브랜드 톤을 정리한 공통 컨텍스트 파일을 만듭니다. 다른 스킬들은 이 컨텍스트를 먼저 읽고, 이미 있는 정보는 다시 묻지 않습니다.

예시:

```text
Use $product-marketing to create a product marketing context for my SaaS.
```

그 다음 필요한 스킬을 호출하세요:

```text
Use $copywriting to improve this landing page copy.
Use $cro to audit this signup page and suggest experiments.
Use $seo-audit to review this website for SEO issues.
Use $emails to write a 5-email onboarding sequence.
Use $ads to plan a Google Ads campaign.
```

### 스킬 목록

| 영역 | 스킬 |
| --- | --- |
| Product and strategy | `product-marketing`, `marketing-ideas`, `marketing-psychology`, `customer-research`, `pricing`, `launch` |
| Copy and content | `copywriting`, `copy-editing`, `content-strategy`, `emails`, `cold-email`, `social`, `sms`, `video`, `image` |
| SEO | `seo-audit`, `ai-seo`, `programmatic-seo`, `schema`, `site-architecture`, `aso`, `directory-submissions` |
| Conversion and growth | `cro`, `ab-testing`, `signup`, `onboarding`, `popups`, `paywalls`, `lead-magnets`, `free-tools` |
| Paid and creative | `ads`, `ad-creative`, `analytics` |
| Retention and revenue | `churn-prevention`, `referrals`, `revops`, `sales-enablement`, `co-marketing`, `community-marketing`, `competitors`, `competitor-profiling` |

### 라이선스와 출처

원본 MarketingSkills는 Corey Haines가 만든 MIT 라이선스 프로젝트입니다. 이 저장소는 Codex에서 쉽게 설치하고 사용할 수 있도록 패키징한 버전입니다. 자세한 내용은 [NOTICE.md](NOTICE.md)와 [LICENSE](LICENSE)를 확인하세요.

---

## English

This is a Codex-ready marketing skills bundle. It is adapted from Corey Haines' [MarketingSkills](https://github.com/coreyhaines31/marketingskills) and adds Codex installation structure, `agents/openai.yaml` metadata, an installer script, and Korean/English documentation.

### What's Included

- 41 Codex skills for product marketing, copywriting, CRO, SEO, ads, analytics, email, pricing, launch, retention, referrals, and growth
- Each skill's `SKILL.md` plus its required `references/`
- `agents/openai.yaml` metadata for Codex UI/discovery
- `tools/` integration references used by some skills
- `AGENTS.md` so Codex knows how to install this repository correctly

### Install

From a terminal:

```bash
git clone https://github.com/Takinggg/codex-marketing-skills.git
cd codex-marketing-skills
./scripts/install-all.sh
```

To overwrite/update existing installed skills:

```bash
./scripts/install-all.sh --force
```

Restart Codex after installation. Codex reloads available skills on startup.

Default install locations:

- Skills: `${CODEX_HOME:-$HOME/.codex}/skills`
- Tool references: `${CODEX_HOME:-$HOME/.codex}/tools`

### Ask Codex to Install It

Open this repository in Codex and ask:

```text
Install this repository for Codex. Follow AGENTS.md and run ./scripts/install-all.sh.
```

To update an existing install:

```text
Update my installed marketing skills from this repository. Follow AGENTS.md and run ./scripts/install-all.sh --force.
```

### Recommended Workflow

Start with `$product-marketing`. It creates shared context about your product, audience, positioning, messaging, and voice. The other skills check that context first so they can avoid asking questions you have already answered.

Example:

```text
Use $product-marketing to create a product marketing context for my SaaS.
```

Then invoke whichever skill matches the task:

```text
Use $copywriting to improve this landing page copy.
Use $cro to audit this signup page and suggest experiments.
Use $seo-audit to review this website for SEO issues.
Use $emails to write a 5-email onboarding sequence.
Use $ads to plan a Google Ads campaign.
```

### Skill Map

| Area | Skills |
| --- | --- |
| Product and strategy | `product-marketing`, `marketing-ideas`, `marketing-psychology`, `customer-research`, `pricing`, `launch` |
| Copy and content | `copywriting`, `copy-editing`, `content-strategy`, `emails`, `cold-email`, `social`, `sms`, `video`, `image` |
| SEO | `seo-audit`, `ai-seo`, `programmatic-seo`, `schema`, `site-architecture`, `aso`, `directory-submissions` |
| Conversion and growth | `cro`, `ab-testing`, `signup`, `onboarding`, `popups`, `paywalls`, `lead-magnets`, `free-tools` |
| Paid and creative | `ads`, `ad-creative`, `analytics` |
| Retention and revenue | `churn-prevention`, `referrals`, `revops`, `sales-enablement`, `co-marketing`, `community-marketing`, `competitors`, `competitor-profiling` |

### License and Attribution

The original MarketingSkills project is MIT-licensed and was created by Corey Haines. This repository packages the collection for easier Codex installation and use. See [NOTICE.md](NOTICE.md) and [LICENSE](LICENSE).
