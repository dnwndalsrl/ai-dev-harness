# AI Development Harness

**Codex가 아이디어를 실행 가능한 제품으로 구현하도록 돕는 개발 지침과 양식 모음입니다.**

만들고 싶은 서비스를 설명하면 Codex가 제품 기획서(PRD)를 정리합니다. 기획서를 승인하고 개발을 요청하면 Codex가 설계부터 구현, 테스트, 수정까지 진행합니다. 화면이 필요한 제품은 별도 디자인 시안 없이도 시작할 수 있습니다.

## 아이디어가 앱이 되는 과정

![독서 기록 앱을 예로 들어, 아이디어를 설명하고 기획서를 승인한 뒤 Codex가 만든 앱에서 문장을 저장하고 다시 여는 과정](docs/assets/idea-to-app.png)

<details>
<summary>시스템 아키텍처 자세히 보기</summary>

![사용자가 승인한 기획서와 Harness 지침을 바탕으로 Codex가 작업을 나누고, 도구와 독립 검토자를 활용해 제품 코드와 검증 기록을 만듭니다.](docs/assets/harness-architecture.png)

</details>

## 사용 방법

### 1. 제품 폴더 열기

[ZIP 다운로드](https://github.com/dnwndalsrl/ai-dev-harness/archive/refs/heads/main.zip) 후 압축을 푼 폴더 이름을 `ai-dev-harness`로 바꾸거나, 아래 명령을 실행하세요.

```sh
git clone https://github.com/dnwndalsrl/ai-dev-harness.git
```

`ai-dev-harness` 옆에 `my-product` 폴더를 만들고 **Codex에서 `my-product`를 여세요.**

![같은 위치에 ai-dev-harness와 my-product를 나란히 두고 Codex에서 my-product를 엽니다.](docs/assets/open-product-folder.png)

### 2. 기획서 만들기

**이미 승인한 기획서가 있다면** 제품 폴더에 `PRD.md`로 저장하고 3단계로 넘어가세요.

아이디어만 있다면 아래 첫 줄을 바꿔 Codex에 보내세요.

```text
매일 읽은 책과 기억에 남는 문장을 기록하는 앱을 만들고 싶어요.
../ai-dev-harness의 prompts/create-prd.md에 따라 기획서를 작성해 주세요.
제가 결정할 질문은 모아서 물어보고, 결과는 ./PRD.md에 저장해 주세요.
이번에는 기획서 작성과 검토까지만 진행해 주세요.
```

첫 버전에 넣을 기능과 완료 기준을 검토하고 승인하세요. [ChatGPT에서 기획하는 방법](prompts/create-prd.md)도 있습니다.

### 3. 개발 요청하기

제품 폴더에서 아래 요청을 Codex에 보내세요. 기획서 이름이 다르면 `./PRD.md`를 실제 경로로 바꾸세요.

```text
./PRD.md에서 승인한 범위를 제 컴퓨터에서 실행할 수 있게 개발해 주세요.
../ai-dev-harness의 workflows/project-bootstrap.md와
workflows/development-lifecycle.md를 적용해 주세요.
승인 범위 안에서 작업 분할, 도구 선택, 독립 검토와 수정·재검증을 맡깁니다.
제가 결정할 사항은 모아서 물어보고, 마지막에 실행 방법과 검사 결과,
남은 제한을 알려 주세요.
```

디자인을 맡기거나 대표 화면을 먼저 확인하려면 [개발 요청문](prompts/new-project.md)에서 원하는 문장을 추가하세요.

개발이 끝나면 안내에 따라 제품을 실행하고 기획서의 핵심 기능을 직접 확인하세요. **새로운 비용이 발생하거나 제품을 외부에 공개·배포할 때는 별도 승인이 필요합니다.**

[개발 절차](workflows/development-lifecycle.md) · [디자인 과정](workflows/design-development.md) · [품질 기준](policies/quality-assurance.md) · [변경 이력](CHANGELOG.md)
