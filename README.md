# AI Development Harness

### 아이디어에서 기획서로, 승인된 기획서에서 제품으로

**아이디어를 제품 기획서로 정리하고, 개발을 요청하면 Codex가 승인된 범위에서 설계·구현·검증을 이어 가도록 돕는 문서와 템플릿 모음입니다.**

개발자와 비개발자 모두 사용할 수 있습니다. 사용자는 만들고 싶은 제품과 중요한 결정을 정하고, AI는 승인된 범위에서 다음 작업을 이어 갑니다.

**퀄리티 → 오토 → 심플 → 속도**

![핵심 가치의 우선순위: 1. 기능·디자인·사용성의 완성도, 2. 승인 범위 안의 자율 진행, 3. 절차와 기록의 간소화, 4. 재작업 감소와 필요한 검증에 집중](docs/assets/harness-values.png)

[기획 시작 요청문](prompts/create-prd.md) · [개발 시작 요청문](prompts/new-project.md) · [기획서 양식](templates/PRD.md) · [릴리스 변경 이력](CHANGELOG.md)

## 어디서 시작하나요?

기획서가 없다면 편한 환경을 선택하세요. 두 방법 모두 같은 PRD 양식을 사용합니다.

- **일반 ChatGPT에서 기획** — PRD 양식을 다운로드해 대화에 첨부하고, 방법 A의 요청문을 복사해 아이디어를 적으세요. 초안을 검토한 뒤 승인본을 다운로드하거나 전체 Markdown 원문을 `PRD.md`로 저장하세요. [PRD 양식](templates/PRD.md) · [기획 요청문 · 방법 A](prompts/create-prd.md)
- **Codex에서 기획** — 제품 폴더를 열고 방법 B의 요청문에 내려받은 Harness 경로와 아이디어를 넣어 보내세요. 초안을 검토하고 승인 범위를 정하면 제품 폴더에 저장된 `PRD.md`의 경로·버전·승인 상태를 받습니다. [기획 요청문 · 방법 B](prompts/create-prd.md)
- **승인된 PRD로 개발** — Codex에서 제품 폴더를 열고 기존 승인본의 위치와 Harness 경로를 개발 시작 요청문에 넣어 보내세요. 기존 형식과 승인을 그대로 사용할 수 있습니다. [개발 시작 요청문](prompts/new-project.md)

> **PRD는 제품 기획서입니다.** 누구를 위한 제품인지, 어떤 기능이 필요한지, 무엇을 확인하면 완성인지 적습니다.

### 개발을 요청하면 받는 것

- **내 컴퓨터에서 실행해 볼 수 있는 제품**
- **실행 방법과 결과를 확인하는 방법**
- **실제로 수행한 검사·리뷰 결과와 남은 제한**

웹·앱·API 등 제품에 맞는 방법을 선택합니다. 기존 제품의 작은 수정은 필요한 작업과 검사만 진행합니다.

### 화면 디자인도 맡길 수 있나요?

승인된 PRD만으로 시작할 수 있습니다. 신규 UI 제품과 대규모 리디자인에서는 실제 서비스 화면과 적합한 Awesome DESIGN.md 레퍼런스를 참고해 [제품별 디자인 방향](workflows/design-development.md)을 정합니다. 제공된 디자인 시스템을 우선 적용하고, 없다면 제품에 필요한 규칙을 구성합니다. 기존 디자인 시스템이 있다면 [개발 시작 요청문](prompts/new-project.md)에 위치를 덧붙이세요.

[Google Stitch MCP](docs/setup/stitch-mcp.md)는 선택 사항입니다. 제품에 적합하고 연결·사용·전송 등 필요한 승인이 갖춰지면 대표 시안 생성에 우선 사용합니다. 연결만으로 외부 전송·프로젝트 생성·비용 사용이 승인되지는 않습니다. 디자인 시스템과 선택한 생성 경로로 충분하면 다른 생성 스킬은 추가하지 않습니다. 실제 실행 화면의 품질과 조작을 검토하고 필요한 경우에만 전문 스킬을 활용합니다.

## 어떻게 진행되나요?

```mermaid
flowchart TD
    A["사용자 · 승인한 기획서로 개발 요청"] --> B["AI · 기획 확인과 작업 계획"]
    B --> C["AI · 설계와 핵심 사용 흐름 확인"]
    C --> D["AI · 구현 · 검사 · 개선"]
    D --> E{"제품의 품질 기준을 충족했나요?"}
    E -->|보완 필요| D
    E -->|충족| F["제품 · 실행 방법 · 검사 결과 전달"]
```

AI는 작업마다 다음 지시를 기다리지 않습니다. **새로운 제품 방향·비용·권한 결정이 필요한 시점**에 사용자에게 확인하고, 기존 승인 범위 안의 작업은 계속합니다.

검토와 전달 준비가 끝나도, 필요한 사용자 최종 승인은 따로 받습니다. 외부 공개·배포도 별도 승인을 확인합니다.

## 어떤 구조로 동작하나요?

Harness는 개발의 기준을 제공하고, Codex가 이를 읽어 제품을 만듭니다. 스킬·도구·독립 검토는 제품과 과업에 맞게 선택합니다.

![내부 구조: 사용자에게 받은 PRD와 Harness 지침을 Codex 메인 에이전트가 읽고, 필요한 도구·스킬·검토자를 활용해 제품과 검증 기록을 만듭니다. 한 계획과 실제 기록을 확인해 작업을 이어갑니다.](docs/assets/harness-architecture.png)

## 이어서 작업할 때

같은 제품 폴더에서 아래처럼 요청하세요. AI는 기존 계획과 실제 파일·검사 결과를 확인한 뒤 이어갑니다.

> 마지막으로 검증한 지점부터 남은 작업을 이어 주세요.

## 더 알아보기

<details>
<summary><strong>어디까지 AI에게 맡길 수 있나요?</strong></summary>

작업 분할, 제품에 맞는 도구 선택, 승인 범위 안의 구현·검토·수정·재검증을 맡길 수 있습니다. 이미 받은 승인은 같은 범위에서 재사용합니다.

제품에 필요한 개발 패키지의 다운로드와 제품 폴더 안 설치도 [시작 요청문의 선택 문장](prompts/new-project.md)으로 위임할 수 있습니다. 전역 설정, 프로젝트 밖 스킬·플러그인 설치, 새 유료 서비스와 데이터 업로드는 해당 권한을 따로 확인합니다.

[자세한 운영 정책](policies/agent-operation.md)

</details>

<details>
<summary><strong>제품을 개발할 때 어떤 문서를 사용하나요?</strong></summary>

| 자료 | 용도 |
| --- | --- |
| [초기화](workflows/project-bootstrap.md) · [개발 흐름](workflows/development-lifecycle.md) | 새 프로젝트 준비부터 결과 전달까지 |
| [운영 정책](policies/agent-operation.md) · [품질 기준](policies/quality-assurance.md) | AI의 역할, 권한과 완료 판단 |
| [지침 양식](templates/AGENTS.md) · [검사 기록 양식](templates/QA.md) | 제품별 작업 안내와 검증 기록 |
| [기술 설계 양식](templates/ARCHITECTURE.md) · [디자인 양식](templates/DESIGN.md) | 필요한 경우에만 작성하고 기존 문서 재사용 |
| [디자인 절차](workflows/design-development.md) · [참고 자료](design/reference-catalog.md) | UI가 있는 제품의 설계·검토. 실제 사용한 참고 자료만 제품에 고정 보관 |

AI는 필요한 공통 정책을 제품 안에 준비합니다. 기존 제품은 그 프로젝트에 고정된 지침에서 이어갑니다. 정책을 바꿀 때는 [갱신 절차](workflows/project-bootstrap.md)를 따릅니다.

</details>

<details>
<summary><strong>Harness 자체를 수정하거나 검증하려면?</strong></summary>

루트 `AGENTS.md`를 따르고, 변경 후 저장소 루트에서 PowerShell 7로 실행합니다.

```powershell
./tests/verify-harness.ps1
```

[변경 이력](CHANGELOG.md) · [검증·실험 기록](docs/maintenance/harness-validation-summary.md) · [검사기](tests/verify-harness.ps1)

유지보수 이력과 검사기는 제품 초기화의 복사 대상에서 제외합니다. `.gitignore`와 `reports/`는 저장소 제외 규칙과 로컬 실험·증거 관리에 사용합니다.

제품 품질·사용자 개입·개발 속도에 대한 효과는 검증 기록에 적힌 범위에서 판단합니다.

</details>
