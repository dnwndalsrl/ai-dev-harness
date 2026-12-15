# 디자인 레퍼런스 카탈로그

[디자인 개발 절차](../workflows/design-development.md)의 도구·레퍼런스 탐색 자료다. 신규 UI 제품·대규모 리디자인은 아래 선택표와 관련 레퍼런스 후보를 먼저 확인한다. 전부 읽거나 호출하지 않는다. 제공 시스템·Stitch를 실제 적용한 경우에도 제품 품질은 실행 화면과 과업으로 별도 판단한다.

## 역할별 선택표

| 역할 | 기본 선택 | 추가 방법이 필요한 경우 |
| --- | --- | --- |
| 디자인 방향·시스템 | 승인된 PRD, 기존·사용자 제공 시스템, 실제 상용 화면과 해당 Awesome DESIGN.md 원리. 없으면 제품 시스템 자체 구성 | 방향에 해결되지 않은 문제가 있을 때 Anthropic Frontend Design을 선택할 수 있다. 별도 토큰 생성 스킬은 기본에서 제외한다. |
| 대표 시안 | 적합한 신규 화면은 승인된 Stitch, 기존 화면·플랫폼은 직접 실행 시안 | Stitch가 필수가 아니고 부적합·사용 불가일 때 직접 구현 또는 OpenAI frontend-app-builder 등 승인된 생성 경로 하나. |
| 시각 자산·디자인 교환 | 보유 자산·기존 코드 토큰 | 사진·일러스트가 필요하면 Image Gen, Figma는 기존 자산·협업이 필요할 때, Google DESIGN.md는 형식 교환이 필요할 때만 선택한다. |
| 화면 검토·개선 | 실제 렌더·대표 과업·필요한 독립 검토, 기존 QA 정책 | 색상 대비·접근성·오류 복구·상태 전달 등 기본 검토에서 근거가 부족한 문제에 Jakub의 해당 분야를 선택한다. 여러 문제가 얽히면 `better-interface`, 조작감·모션의 추가 진단에는 Emil을 검토한다. |
| 구현·기능 검증 | Superpowers의 해당 방법, 기존 컴포넌트·브라우저·테스트 러너, 단일 계획 | 웹 렌더 진단에 frontend-testing-debugging 또는 Playwright 등 적합한 기존 도구. UI 라이브러리는 제품·스택에 따라 선택한다. |

신규 스킬은 특정 문제와 기대 결과가 있고 현재 제공되는 방법으로 충분하지 않을 때만 운영 정책 6절에 따라 검토한다. 현재 세션 노출·실제 호출·산출물·제품 기여도는 별개다. 선택 스킬이 없다면 동등한 검토 방법으로 진행하며 필수 지정 도구·필수 검토의 차단을 통과로 처리하지 않는다.

## 레퍼런스 선택

[Awesome DESIGN.md 컬렉션](https://github.com/VoltAgent/awesome-design-md/tree/fcc70284932276d085f01ef9f83edde90b1258cb)은 전문 서비스의 디자인 원리를 서술한 **참고 자료**이며 설치형 생성 스킬이 아니다. 같은 업무·기기·화면에 적합한 항목을 찾아 관련 실제 화면과 대조한다. 선정 근거는 프로젝트 설계에 연결한다. 아래 표는 2026-12-08 KST에 읽은 제3자 분석의 요약이며 실제 앱 내부나 기기의 측정치는 아니다. 특히 마케팅 화면을 업무 화면의 기준으로 그대로 옮기지 않는다. 제품별 정보 밀도·첫 행동·상태 처리·가독성을 실제 관찰로 판단하고 자산과 브랜드는 직접 복제하지 않는다.

## 서비스 유형별 후보

| 제품·참고 후보 | 참고할 원리와 주의점 | 원본 |
| --- | --- | --- |
| B2B SaaS · Stripe | 기술적 설명과 정량 정보의 위계. 복잡한 업무에는 홍보 화면보다 실제 자료·상태를 우선한다. | [Stripe](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/stripe/DESIGN.md) |
| 업무 도구 · Linear | 정제된 강조, 높은 정보 밀도, 얇은 표면 경계와 컴팩트한 배치. 실제 관리자 표와 상태는 따로 확인한다. | [Linear](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/linear.app/DESIGN.md) |
| AI 제품 · Claude | 소개 화면의 편집적 인상과 명확한 메시지. 실제 대화·편집·오류 흐름은 별도로 설계한다. | [Claude](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/claude/DESIGN.md) |
| 개발자 플랫폼 · Vercel | 기술 정보의 명료한 구조와 모듈 구분. 로그·오류의 대비와 줄바꿈이 중요하다. | [Vercel](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/vercel/DESIGN.md) |
| 콘텐츠 탐색 · Spotify | 콘텐츠 중심 시각 분류, 탐색 레일과 지속 행동. 실제 키보드·터치 탐색과 자산 권리를 확인한다. | [Spotify](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/spotify/DESIGN.md) |
| 상품·여행 · Airbnb | 사진 중심 비교와 검색·가격·평점의 배치. 필요한 상품 정보와 승인된 사진을 우선한다. | [Airbnb](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/airbnb/DESIGN.md) |
| 모바일 반복 작업 · Todoist | 빠른 시작과 제한된 행동 강조. 실제 앱의 터치·긴 텍스트·가상 키보드를 따로 확인한다. | [Todoist](https://github.com/VoltAgent/awesome-design-md/blob/main/design-md/todoist/DESIGN.md) · [제공처](https://getdesign.md/design-md/todoist) |
| 브랜드·랜딩 · Framer | 표현 중심 소개와 제품 쇼케이스. 읽기 순서와 주요 행동, 모션 감소를 확인한다. | [Framer](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/framer/DESIGN.md) |
| 데스크톱 · Sketch | 작업 구역의 분리와 패널 그룹화. 실제 앱의 창 크기·단축키·밀도를 따로 확인한다. | [Sketch](https://github.com/VoltAgent/awesome-design-md/blob/main/design-md/sketch/DESIGN.md) · [제공처](https://getdesign.md/design-md/sketch) |

## 리비전과 사용 조건

| 대상 | 실제 확인한 리비전·라이선스 | 적용 기준 |
| --- | --- | --- |
| Stripe, Linear, Claude, Vercel, Spotify, Airbnb, Framer | 행의 원본 링크에 고정한 컬렉션 스냅샷은 `fcc70284932276d085f01ef9f83edde90b1258cb`다. 루트 MIT 선언을 확인했다. [컬렉션 LICENSE](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/LICENSE) | MIT 적용 자료의 복사본 또는 실질적 부분을 재배포하면 해당 저작권·허가 고지를 보존한다. 브랜드, 글꼴, 사진 권리는 별도로 확인한다. |
| Todoist, Sketch | `main`의 파일 본문을 읽었다. 조회한 내용의 커밋 SHA는 **UNVERIFIED**다. 두 파일은 `analyzedBy: getdesign.md`, `source`, 자체 `license`를 명시한다. [getdesign.md License](https://getdesign.md/license) | 제공자 조건은 파일·미리보기의 개인·상업 프로젝트 활용을 허용하며 원본의 공개 재게시·재판매를 제한한다. 공유할 때 별도 출처·라이선스 행과 귀속 주석을 보존해야 한다. |
| Google DESIGN.md | 규격 저장소의 Apache-2.0 선언을 확인했다. [Google DESIGN.md LICENSE](https://github.com/google-labs-code/design.md/blob/main/LICENSE) | 형식 참조와 레퍼런스별 사용 조건은 각각 확인한다. |

## 필요한 경우에만 선택하는 전문 스킬

아래 링크는 2026-12-10 KST에 조사한 고정 원본이다. 새 버전의 실행 효과나 전체 배포물 보안은 확인하지 않았다. 스킬 자체의 필수 인계·사용 조건이 승인된 경로에 맞을 때 선택한다. 프로젝트에서 실제 쓴 원본·버전·선택 이유를 고정한다.

| 후보와 고정 원본 | 제품 적합성과 한계 | 지원 환경·접근 범위·사용 조건 |
| --- | --- | --- |
| [Anthropic Frontend Design](https://github.com/anthropics/skills/blob/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design/SKILL.md) | 웹의 제품별 방향·서체·레이아웃을 정하고 브리프와 재대조한다. 텍스트 지침 중심으로 준비 부담이 작다. 고밀도 앱에는 과업 순서를 먼저 적용한다. | 공식 문서는 Claude 대상. 격리된 Codex 세션의 명시적 호출로 합성 화면을 생성했다. 본문에 필수 셸·외부 호출이 없고 브리프와 대상 UI를 읽어 구현한다. 실제 화면 비교는 Harness에서 확보한다. [Apache-2.0](https://github.com/anthropics/skills/blob/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design/LICENSE.txt) |
| [OpenAI Build Web Apps / frontend-app-builder](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/skills/frontend-app-builder/SKILL.md) | 이미지가 핵심인 새 웹 화면·리디자인. 시안과 렌더 간 차이를 찾기 좋지만 섹션별 생성 비용과 원본의 10/10 반복 조건이 있다. 예산·종료 조건이 맞을 때 선택한다. | Codex 플러그인. 본문은 Image Gen, 이미지 열람, Browser/IAB 또는 조건부 Playwright를 사용한다. 생성 서비스에 보내는 브리프·참조 이미지와 프로젝트 내 시안·자산·코드·캡처 경로를 확인한다. 결제·DB 등 동봉 스킬은 별도 범위다. [매니페스트의 MIT 선언](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/.codex-plugin/plugin.json) · [브라우저 조건](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/skills/frontend-testing-debugging/SKILL.md) |
| [Jakub Krehel Interface Skills](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/skills/better-interface/SKILL.md) | STEP 04의 한 제품 비교에서 오류 복구와 접근성에 관한 추가 근거를 얻었다. 기본 검토와 실제 제품 검증·독립 검토를 유지한다. 비교에 쓴 문서 46개를 모든 프로젝트에서 읽거나 중복 검토할 필요는 없다. | 종합 검토 `better-interface`는 지침·소스·렌더와 관련 검사를 바탕으로 7개 분야 스킬의 결과를 통합한다. 누락 분야는 미검토다. 필수 외부 API는 명시되지 않는다. 변경분 전용 `interface-review`는 사용자 호출 전용이다. [Codex 메타데이터](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/skills/better-interface/agents/openai.yaml) · [변경 리뷰](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/skills/interface-review/SKILL.md) · [MIT](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/LICENSE) |
| [Emil Design Engineering](https://github.com/emilkowalski/skills/blob/5feb47473c2b4f0b160c7d82f5361e0669e6864f/skills/emil-design-eng/SKILL.md) | 팝오버 기준점·반복 입력·터치·모션 감소처럼 조작감 문제 하나를 진단한다. 전체 제품 방향이나 정적 시안 평가에는 범위가 좁다. | 일반 Agent Skills 배포. 검토한 본문은 CSS·컴포넌트 구현과 전후 사유를 다루며 필수 스크립트·API를 지정하지 않는다. 프로젝트 파일과 실제 입력 상태가 대상이다. 독립 실행 효과는 미검증이다. [배포 안내](https://github.com/emilkowalski/skills/blob/5feb47473c2b4f0b160c7d82f5361e0669e6864f/README.md) · [MIT](https://github.com/emilkowalski/skills/blob/5feb47473c2b4f0b160c7d82f5361e0669e6864f/LICENSE) |

- **Stitch** — 사용 방법·권한은 [디자인 절차](../workflows/design-development.md)를 따른다. Stitch가 선택 사항이면 연결이 없어도 승인 범위에서 직접 실행 시안을 만들 수 있다. Content Studio V2에서 사용자 제공 시스템, 공개 서비스 레퍼런스, Stitch 대표 시안과 실제 렌더를 사용했다. 개별 도구의 미적 완성도·시간·비용 기여는 미검증이다.
- **실제 웹 검토** — [frontend-testing-debugging 고정 원본](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/skills/frontend-testing-debugging/SKILL.md)은 실제 브라우저 진단 역할이다. 기존 검사 도구로 충분하면 별도 스킬을 필수로 두지 않는다.
- **Image Gen** — 별도 사진·일러스트가 제품에 필요할 때 권리·전송·비용을 확인한다. 생성한 시안·이미지는 실제 구현 검증의 대체가 아니다. [이용 조건](https://openai.com/policies/terms-of-use/)

기존 조사 후보 중 역할이 겹치거나 필요성이 확인되지 않은 기술은 현재 선택표에서 제외했다. [이전 조사 원본](https://github.com/dnwndalsrl/ai-dev-harness/blob/cf7cc98c873d84b2196d0eccdf7d9e5d1009ac22/design/reference-catalog.md)에 실행 조건과 라이선스를 보존한다. 전체 플러그인 설치·별도 생성/비평 도구 동시 호출·복수 시안을 기본으로 요구하지 않는다.

## UI 컴포넌트 라이브러리

기존 디자인 시스템의 토큰·컴포넌트·입력 동작부터 확인한다. 빈 부분이 있을 때만 제품 과업, 플랫폼·스택 호환성, 키보드·포커스, 테마 조정 비용, 의존성·라이선스와 유지보수 부담을 비교한다. 채택한 버전·원본과 조정한 범위를 프로젝트에 기록한다.

| 후보 | 사용 조건과 근거 |
| --- | --- |
| [shadcn/ui](https://ui.shadcn.com/docs) | 컴포넌트 소스를 제품에 포함해 조정·유지할 때 검토한다. 개별 생산성과 최종 제품 품질에 대한 기여는 미확정이다. |
| [Ant Design](https://ant.design/) · [Mantine](https://mantine.dev/) | React 환경에서 표·폼 등 필요한 구성 요소와 테마가 기존 업무 화면·디자인 시스템에 맞는지 확인할 후보다. 이 릴리스에서 제품 실행은 미검증이다. |
| [Bootstrap](https://getbootstrap.com/) | 기존 웹 스택에서 CSS 레이아웃·컴포넌트를 재사용할 때 검토한다. 이 릴리스에서 제품 실행은 미검증이다. |
| [Radix UI](https://www.radix-ui.com/primitives) | 표현을 직접 설계하며 대화상자·포커스 같은 기본 동작이 필요할 때 검토한다. 단독 도입 효과는 미검증이다. |
| 기타 라이브러리·플랫폼 기본 UI | 네이티브 앱이나 다른 웹 스택에서는 해당 플랫폼의 기존 시스템을 사용하거나 필요한 요소만 직접 구현할 수 있다. React와 특정 라이브러리는 공통 전제 조건이 아니다. |
