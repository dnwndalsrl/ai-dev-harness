# 디자인 레퍼런스 카탈로그

조회일은 **2026-12-08 KST**다. 각 행은 실제 읽은 Awesome DESIGN.md의 제3자 분석을 요약한다. 표의 정보 밀도 평가는 이 파일럿에서 분석 문서의 화면 묘사를 읽고 판단한 값이다. 브랜드 원본 화면이나 네이티브 앱의 측정치는 포함하지 않았다. [컬렉션과 파일 구조](https://github.com/VoltAgent/awesome-design-md)

## 제품별 도구 선택

아래 분석은 시각 레퍼런스 후보를 찾는 데 쓴다. 신규 UI 제품·대규모 리디자인은 [디자인 개발 절차](../workflows/design-development.md)에 따라 실제 상용 서비스 화면을 확인한다. 채택한 원리·도구 조건은 프로젝트 설계 결정에 연결하고 사용한 고정 원본과 필요한 참조를 출처 기록에 남긴다.

| 도구·방법 | 선택과 근거 |
| --- | --- |
| Superpowers | **통합**. 테스트 우선·디버깅·검토·완료 확인을 해당 작업에 사용한다. 별도 계획·인계·특정 모델을 기본 절차에서 제거한다. |
| Codex Plan·계획 파일 | **통합**. 재개 가능한 기준 계획 하나를 선택하고 실행기 기록은 재개 시 대조한다. |
| 독립 검토자·Subagent / Worktree | **유지**. 독립 판단이 필요한 경우 별도 검토자를 확보한다. 병렬 변경 격리에 이점과 권한이 있을 때만 Worktree를 사용한다. |
| 플랫폼 기본 UI·브라우저·기존 테스트 러너 | **유지**. 실제 제품 표면에서 렌더와 조작을 검토한다. Playwright는 지원 웹에서 기존 검사와 맞을 때 사용한다. |
| Google Stitch MCP | 디자인 절차의 연결·승인 조건을 충족하면 대표 시안 생성에 우선 사용한다. 실제 시안 생성 성공은 사용자 확인 결과다. 전체 제품의 디자인 품질 향상은 Content Studio V2의 실제 결과를 확인하기 전까지 **UNVERIFIED**다. |
| Build Web Apps / frontend-app-builder · Image Gen | **유지**. 웹 시안·이미지가 인수 판단에 기여하고 비용·전송 범위가 맞을 때 사용한다. |
| Figma · Awesome DESIGN.md / Google DESIGN.md | **유지**. 각각 협업·라이브러리, 참고 원리, 선택적 토큰 형식에 사용한다. |
| Anthropic Frontend Design · Jakub Interface Skills · Emil Design Engineering | **유지**. 새 웹 방향, 화면 리뷰, 입력 피드백에 각각 필요한 역할만 선택한다. |
| UI UX Pro Max · Impeccable · Taste · Hallmark · Vercel Web Design Guidelines | **유지**. 패턴 검색·렌더 비평·브랜드 표현·소재·코드 규칙 등 아래에 명시한 문제가 있을 때 검토하는 후보로 둔다. |
| shadcn/ui · Ant Design · Mantine · Bootstrap · Radix UI | **통합**. 기존 디자인 시스템·플랫폼과의 호환성, 상호작용·접근성·유지 비용으로 필요한 구성 요소만 선택한다. |
| Visual Companion·복수 시안 비교 | **제거**. 공통 시작 절차에서 제외하고 대표 흐름의 실제 조작을 기본으로 삼는다. 방향 비교 자체가 필요할 때만 비교한다. |

개별 도구의 자동 호출, 제품 품질·개발 속도 개선은 제품별 검증이 필요하다.

## 선정 기준

1. **업무와 화면을 일치시킨다.** 반복 데이터 입력·탐색을 설계할 때는 데이터 밀도와 레이아웃의 안정성을 본다. 방문자가 제품을 처음 이해해야 할 때는 스크롤 순서, 설명과 주요 행동의 명확성을 본다.
2. **정보 밀도를 비교한다.** 제목의 우선순위, 반복 행의 구분, 보조 문구의 대비, 필터와 상태 처리, 좁은 폭의 동작을 실제 서비스의 대표 데이터 기준으로 읽는다.
3. **재사용할 원리를 기술한다.** 색의 역할, 제목 계층, 열 배치, 컴포넌트 상태를 프로젝트 용어로 다시 적는다. 자체 색상·글꼴·아이콘을 정하고, 브랜드 특유의 시각 표현과 상품 자산의 사용 조건은 별도로 확인한다.
4. **출처와 권리를 고정한다.** 같은 화면 유형에 가장 맞는 레퍼런스 한 개를 중심에 둔다. 파일 경로·조회일·확인 가능한 커밋을 적고 문서별 권리를 먼저 확인한다. 자료를 복사할 필요가 없으면 원리 요약과 링크로 남긴다.

## 서비스 유형별 후보

| 유형 · 후보 | 철학과 정보 밀도 | 색상과 타이포그래피 | 레이아웃과 주요 컴포넌트 | 적용 조건과 원본 |
| --- | --- | --- | --- | --- |
| B2B SaaS · Stripe | 금융 인프라를 기술적으로 설명하면서 제품 신뢰를 구축한다. 마케팅은 중간 밀도, 금액·데이터 영역의 밀도는 높다. | 깊은 네이비·인디고와 히어로 메시, 가는 Söhne 계열 제목과 고정폭 숫자를 기술한다. | 큰 소개 섹션과 밝은 카드, 짧은 알약 버튼. 분석에는 어두운 대시보드 방향도 있다. | 복잡한 B2B 제품의 메시지와 정량 정보 위계에 적합하다. 자체 폰트와 행동 색을 정하고 동작 UI에서 마케팅 밀도를 낮춘다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/stripe/DESIGN.md) |
| 관리자·업무 관리 · Linear | 정밀한 도구 느낌, 높은 밀도와 정제된 강조를 묘사한다. | 어두운 표면과 밝은 본문, 제한적 보랏빛 강조, 간격을 좁힌 자체 산세리프 제목. | 얇은 경계로 표면을 나누고 컴팩트한 버튼·제품 예시·그리드를 정렬한다. | 반복 작업의 읽기 순서와 표면 구분에 적합하다. 커뮤니티가 주로 마케팅·제품 예시를 분석했으므로 관리자 테이블과 상태는 직접 검증한다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/linear.app/DESIGN.md) |
| AI 서비스 · Claude | 따뜻한 편집 디자인으로 AI를 소개한다. 설명 영역은 낮거나 중간 밀도다. | 밝은 크림과 코럴, 어두운 제품 예시. 큰 세리프 제목과 인문적 산세리프 본문을 대비시킨다. | 메시지 중심의 큰 제목, 어두운 모델·코드 카드와 핵심 버튼. | 대화형 AI의 진입 설명 또는 온보딩에 적합하다. 실제 채팅에서는 기록 읽기, 입력, 오류, 응답 중 상태를 별도로 설계한다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/claude/DESIGN.md) |
| 개발자 플랫폼 · Vercel | 기술 안건을 명확히 보이는 무채색 구성과 중간 밀도다. | 검정·흰색이 기본이고 그라디언트는 큰 소개 영역에 집중한다. Geist 계열 산세리프와 모노스페이스 기술 라벨을 묘사한다. | 그리드, 경계선, 알약형 버튼, 기술 지표 레이블로 모듈을 나눈다. | 배포·문서·CLI 진입점의 위계에 적합하다. 로그·오류에서는 대비와 줄바꿈을 우선하고 제품 이미지에만 장식적 색을 제한한다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/vercel/DESIGN.md) |
| 일반 소비자 · Spotify | 콘텐츠 발견을 위한 중간~높은 밀도. 그래픽이 분류와 탐색을 돕는다. | 어두운 배경과 녹색 행동, 굵기 차이가 큰 산세리프. 콘텐츠 색은 카드에 집중한다. | 콘텐츠 카드·레일, 원형 재생 동작, 지속적으로 보이는 플레이어 영역. | 탐색형 소비자 서비스에 적합하다. 음원·앨범 자산 권리를 분리하고 가로로 흐르는 레일의 키보드 탐색을 확인한다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/spotify/DESIGN.md) |
| 이커머스 · Airbnb | 상품·공간을 시각적으로 비교하는 마켓플레이스다. 사진 카드가 주인공이며 리스트 밀도는 중간이다. | 흰색 기반에 코럴을 주요 행동에 한정하고 자체 폰트의 중간 굵기를 활용한다. | 큰 검색 입력, 간격을 둔 상품 그리드, 둥근 미디어 카드와 평점. | 탐색형 상품이나 예약 목록에 적합하다. 가격·배송·재고의 필요 정보와 승인된 사진을 우선한다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/airbnb/DESIGN.md) |
| 모바일 중심 · Todoist | 반복 과업을 부담 없이 시작하는 차분한 방향이다. 문서의 홍보 화면은 낮은~중간 밀도다. | 따뜻한 바탕, 단일 붉은 행동, Graphik 계열 제목과 Inter 본문을 묘사한다. | 강조 버튼, 파스텔 타일과 탭, 좁은 폭에서 읽을 순서를 단순화하는 섹션. | 빠른 입력이 우선인 모바일 서비스의 강조 배치에 적합하다. 네이티브 앱 내부는 분석 범위에 없으므로 터치·가상 키보드·긴 제목은 따로 확인한다. [GitHub 원본](https://github.com/VoltAgent/awesome-design-md/blob/main/design-md/todoist/DESIGN.md) · [분석 제공처](https://getdesign.md/design-md/todoist) |
| 랜딩 페이지 · Framer | 화면 자체를 제품 설명에 쓰는 표현 중심의 낮은~중간 밀도다. | 검정 바탕과 흰색 대형 제목, 파란색 선택 표시, 제품 예시의 다색 그라디언트. GT Walsheim 계열의 조밀한 제목을 묘사한다. | 큰 소개 단, 그라디언트 쇼케이스, 흰색 알약 버튼과 반투명 카드. | 시각적으로 설명하기 쉬운 창작 도구나 서비스 소개에 적합하다. 모션 감소·콘텐츠 읽기·초기 주요 행동을 별도로 확인한다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/framer/DESIGN.md) |
| 데스크톱 앱 · Sketch | 데스크톱 도구의 작업 공간과 기능을 차분히 설명한다. 기능 소개는 중간 밀도다. | 부드러운 회색, 어두운 행동, 파스텔 분위기. Reckless 계열 세리프와 Inter 조합을 묘사한다. | 제품 예시를 큰 묶음에 배치하고 세부 기능을 얇은 경계의 그리드와 검은 알약 버튼으로 구분한다. | 데스크톱 도구의 패널 그룹화에 참고한다. 공개 홍보 화면의 분석이므로 실제 앱의 키보드 단축키, 창 크기, 패널 밀도는 사용자 작업으로 검증한다. [GitHub 원본](https://github.com/VoltAgent/awesome-design-md/blob/main/design-md/sketch/DESIGN.md) · [분석 제공처](https://getdesign.md/design-md/sketch) |

## 리비전과 사용 조건

| 대상 | 실제 확인한 리비전·라이선스 | 적용 기준 |
| --- | --- | --- |
| Stripe, Linear, Claude, Vercel, Spotify, Airbnb, Framer | 행의 원본 링크에 고정한 컬렉션 스냅샷은 `fcc70284932276d085f01ef9f83edde90b1258cb`다. 루트 MIT 선언을 확인했다. [컬렉션 LICENSE](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/LICENSE) | MIT 적용 자료의 복사본 또는 실질적 부분을 재배포하면 해당 저작권·허가 고지를 보존한다. 브랜드, 글꼴, 사진 권리는 별도로 확인한다. |
| Todoist, Sketch | `main`의 파일 본문을 읽었다. 조회한 내용의 커밋 SHA는 **UNVERIFIED**다. 두 파일은 `analyzedBy: getdesign.md`, `source`, 자체 `license`를 명시한다. [getdesign.md License](https://getdesign.md/license) | 제공자 조건은 파일·미리보기의 개인·상업 프로젝트 활용을 허용하며 원본의 공개 재게시·재판매를 제한한다. 공유할 때 별도 출처·라이선스 행과 귀속 주석을 보존해야 한다. |
| Google DESIGN.md | 규격 저장소의 Apache-2.0 선언을 확인했다. [Google DESIGN.md LICENSE](https://github.com/google-labs-code/design.md/blob/main/LICENSE) | 형식 참조와 레퍼런스별 사용 조건은 각각 확인한다. |

## 디자인 스킬 조사 · 2026-12-10 KST

아래 이름은 확인한 커밋의 실제 SKILL.md로 연결된다. 원본 본문, 명시된 라이선스와 주요 실행 경로를 읽어 제품 적합성과 도입 부담을 판단했다. 파일·통신 범위는 해당 경로가 요구하는 동작이며 권한의 기술적 상한은 Sandbox가 정한다. 원본 조사는 배포물 전체의 보안 감사나 품질·속도 측정까지 포함하지 않는다. 외부 설치 도구 자체와 이미지·폰트 등 개별 자산에는 별도 조건이 적용된다.

| 후보와 고정 원본 | 제품 적합성과 한계 | 지원 환경·접근 범위·사용 조건 |
| --- | --- | --- |
| [Anthropic Frontend Design](https://github.com/anthropics/skills/blob/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design/SKILL.md) | 웹의 제품별 방향·서체·레이아웃을 정하고 브리프와 재대조한다. 텍스트 지침 중심으로 준비 부담이 작다. 고밀도 앱에는 과업 순서를 먼저 적용한다. | 공식 문서는 Claude 대상. 격리된 Codex 세션의 명시적 호출로 합성 화면을 생성했다. 본문에 필수 셸·외부 호출이 없고 브리프와 대상 UI를 읽어 구현한다. 실제 화면 비교는 Harness에서 확보한다. [Apache-2.0](https://github.com/anthropics/skills/blob/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design/LICENSE.txt) |
| [UI UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/7a2be2524d438f1b9518172cdefcafde63d8ef9a/.claude/skills/ui-ux-pro-max/SKILL.md) | 웹·모바일·데스크톱의 제품 유형·스택별 패턴을 찾는다. 탐색에 적합하며 결과 표만으로 화면의 완성도를 판정할 수 없다. | Codex CLI 명시. Python 3 표준 라이브러리로 로컬 CSV를 검색한다. 검색 경로는 오프라인 사용 가능. 선택 옵션 `--persist`는 지정 출력 폴더에 MASTER.md·페이지·토큰을 쓸 수 있어 조회 위주로 사용한다. 설치 CLI 취득은 별도 통신이다. [검색](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/7a2be2524d438f1b9518172cdefcafde63d8ef9a/src/ui-ux-pro-max/scripts/search.py) · [저장](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/7a2be2524d438f1b9518172cdefcafde63d8ef9a/src/ui-ux-pro-max/scripts/design_system.py) · [MIT](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/7a2be2524d438f1b9518172cdefcafde63d8ef9a/LICENSE) |
| [OpenAI Build Web Apps / frontend-app-builder](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/skills/frontend-app-builder/SKILL.md) | 이미지가 핵심인 새 웹 화면·리디자인. 시안과 렌더 간 차이를 찾기 좋지만 섹션별 생성 비용과 원본의 10/10 반복 조건이 있다. 예산·종료 조건이 맞을 때 선택한다. | Codex 플러그인. 본문은 Image Gen, 이미지 열람, Browser/IAB 또는 조건부 Playwright를 사용한다. 생성 서비스에 보내는 브리프·참조 이미지와 프로젝트 내 시안·자산·코드·캡처 경로를 확인한다. 결제·DB 등 동봉 스킬은 별도 범위다. [매니페스트의 MIT 선언](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/.codex-plugin/plugin.json) · [브라우저 조건](https://github.com/openai/plugins/blob/535d6314a63d393be38c2c2f5d7dc1e642486cfd/plugins/build-web-apps/skills/frontend-testing-debugging/SKILL.md) |
| [Impeccable](https://github.com/pbakaus/impeccable/blob/c0ae45fa57f093938c506571bb9de28b636353ca/.agents/skills/impeccable/SKILL.md) | 기존 화면을 critique·polish하며 렌더 증거와 지적을 연결한다. 복합 화면에 적합하다. 네이티브 평가는 웹 detector와 범위가 다르다. | Codex CLI 지원. context가 프로젝트 문서를 읽는다. 런처가 동봉·캐시 엔진을 찾거나 첫 실행에 GitHub 릴리스 바이너리를 내려받아 캐시에 쓴다. critique 기록은 `.impeccable/`에 남을 수 있다. live 서버·브라우저 주입·훅·위임은 개별 검토 대상이다. [Windows 런처](https://github.com/pbakaus/impeccable/blob/c0ae45fa57f093938c506571bb9de28b636353ca/.agents/skills/impeccable/scripts/impeccable.cmd) · [critique](https://github.com/pbakaus/impeccable/blob/c0ae45fa57f093938c506571bb9de28b636353ca/.agents/skills/impeccable/reference/critique.md) · [Apache-2.0](https://github.com/pbakaus/impeccable/blob/c0ae45fa57f093938c506571bb9de28b636353ca/LICENSE) |
| [Jakub Krehel Interface Skills](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/skills/better-interface/SKILL.md) | 대표 과업의 실제 화면을 분야별로 보고 근거·영향순으로 통합한다. 작은 변경에는 타이포 등 단일 분야가 가볍다. | better-interface에 Codex 메타데이터가 있다. 리뷰 본문은 프로젝트 지침·소스·렌더를 읽고 프로젝트의 관련 검사 명령을 쓴다. 7개 better-* 문서에 의존하며 누락 분야는 미검토다. 필수 외부 API는 명시되지 않는다. diff 전용 interface-review는 사용자 호출 전용이다. [Codex 메타데이터](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/skills/better-interface/agents/openai.yaml) · [변경 리뷰](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/skills/interface-review/SKILL.md) · [MIT](https://github.com/jakubkrehel/skills/blob/db4bc36c5ad3689c880b638a9d97aefee2ce25d4/LICENSE) |
| [Taste Skill](https://github.com/Leonxlnx/taste-skill/blob/952435f63acece7d2fcb4b4d3c1786c1c43603e0/skills/taste-skill/SKILL.md) | 사진·카피·레이아웃이 중요한 기업 사이트 후보. 실제 브라우저 검사와 수정 종료 훅을 제공한다. 섹션·모션 양식이 강해 업무 도구 기본값으로 쓰기 어렵다. | Codex 플러그인 제공. Node 22+와 Chrome·Edge·Chromium, 선택적 ffmpeg. gate가 `.taste-skill/` 상태를 쓰고 종료에 관여한다. 동봉 사진은 로컬, 추가 사진·폰트·아이콘은 외부 통신과 자산 쓰기가 발생한다. [종료 훅](https://github.com/Leonxlnx/taste-skill/blob/952435f63acece7d2fcb4b4d3c1786c1c43603e0/skills/taste-skill/scripts/gate.mjs) · [사진 처리](https://github.com/Leonxlnx/taste-skill/blob/952435f63acece7d2fcb4b4d3c1786c1c43603e0/skills/taste-skill/scripts/photos.mjs) · [MIT](https://github.com/Leonxlnx/taste-skill/blob/952435f63acece7d2fcb4b4d3c1786c1c43603e0/LICENSE) |
| [Hallmark](https://github.com/skystarmedia/hallmark-skill/blob/7da0d4a436552d38b9b5af9a69e2abb2f757b3d3/SKILL.md) | 브랜드 웹의 테마·실제 소재·hero 검토에 특화한다. 기존 디자인에 적용하려면 원본이 Hallmark 명시 호출을 요구하므로 자동 리디자인 후보에서 제외한다. | Codex CLI 경로 명시. 정적 lint는 Node 18+, 렌더는 puppeteer-core와 Chromium 계열이 필요하다. 대상 파일·URL·선택한 디버깅 포트를 읽고 CSS·캡처·`.hallmark/`를 쓴다. 선택적 Together AI 이미지 호출은 키·외부 전송·비용을 수반한다. [환경](https://github.com/skystarmedia/hallmark-skill/blob/7da0d4a436552d38b9b5af9a69e2abb2f757b3d3/references/flow.md) · [캡처](https://github.com/skystarmedia/hallmark-skill/blob/7da0d4a436552d38b9b5af9a69e2abb2f757b3d3/scripts/capture.mjs) · [외부 API](https://github.com/skystarmedia/hallmark-skill/blob/7da0d4a436552d38b9b5af9a69e2abb2f757b3d3/scripts/imagegen.mjs) · [MIT](https://github.com/skystarmedia/hallmark-skill/blob/7da0d4a436552d38b9b5af9a69e2abb2f757b3d3/LICENSE) |
| [Emil Design Engineering](https://github.com/emilkowalski/skills/blob/5feb47473c2b4f0b160c7d82f5361e0669e6864f/skills/emil-design-eng/SKILL.md) | 팝오버 기준점·반복 입력·터치·모션 감소처럼 조작감 문제 하나를 진단한다. 전체 제품 방향이나 정적 시안 평가에는 범위가 좁다. | 일반 Agent Skills 배포. 검토한 본문은 CSS·컴포넌트 구현과 전후 사유를 다루며 필수 스크립트·API를 지정하지 않는다. 프로젝트 파일과 실제 입력 상태가 대상이다. 독립 실행 효과는 미검증이다. [배포 안내](https://github.com/emilkowalski/skills/blob/5feb47473c2b4f0b160c7d82f5361e0669e6864f/README.md) · [MIT](https://github.com/emilkowalski/skills/blob/5feb47473c2b4f0b160c7d82f5361e0669e6864f/LICENSE) |
| [Vercel Web Design Guidelines](https://github.com/vercel-labs/agent-skills/blob/5a37a6329fbad3666c3207392a6a7c0110e92efb/skills/web-design-guidelines/SKILL.md) | 지정 파일의 웹 규칙 위반을 줄 단위로 찾는다. 빠른 코드 검토에 적합하고 브랜드 적합성·실제 화면 판단은 별도다. | 일반 Agent Skills 배포. 이 고정본은 동봉 command.md와 지정 소스만 읽으며 매 리뷰의 네트워크 조회를 금한다. gh·curl은 규칙 갱신용이다. Codex에서의 실제 호출은 미검증이다. [동봉 규칙](https://github.com/vercel-labs/agent-skills/blob/5a37a6329fbad3666c3207392a6a7c0110e92efb/skills/web-design-guidelines/references/command.md) · [저장소 MIT 선언](https://github.com/vercel-labs/agent-skills/blob/5a37a6329fbad3666c3207392a6a7c0110e92efb/README.md) |

Emil·Vercel·Jakub의 README가 안내하는 공통 배포 CLI는 Codex와 프로젝트 단위 설치를 명시한다. 확인한 CLI 버전의 설치 조건은 Node.js 22.20 이상이다. 이는 문서형 스킬을 읽는 데 필요한 런타임과 구별된다. Vercel의 동봉 규칙 원본에도 MIT 본문이 있다. [CLI 원본](https://github.com/vercel-labs/skills/blob/b8bd9835b665fc434c9ed54247a5f320a4208707/README.md) · [규칙 원본 LICENSE](https://github.com/vercel-labs/web-interface-guidelines/blob/434b7f91364665f2f733b310ec54809bf8f37937/LICENSE)

### 적용 범위와 한계

| 도구 | 선택 조건과 확인할 한계 |
| --- | --- |
| Anthropic Frontend Design · Jakub Krehel Interface Skills | 새 웹 방향에는 생성 도구 한 가지, 기존 화면에는 필요한 리뷰 분야만 고른다. 모든 분야의 자동 호출과 제품 품질 향상은 미검증이다. |
| Emil Design Engineering | 조작감이 수용 조건일 때 해당 상호작용을 실제 입력으로 재검사한다. |
| OpenAI Build Web Apps / frontend-app-builder | 이미지 시안이 필요한 웹 작업에서 예산, 브리프·자산 전송과 렌더 경로를 확인한다. |
| Image Gen | 참조 이미지 권리, 입력 전송·사용 조건과 생성 한도를 먼저 확인한다. 만든 이미지는 승인·비교용이며 구현 검증에는 실제 화면이 필요하다. 실험에 쓰인 모델 리비전은 미확인이다. [도구 안내](https://developers.openai.com/api/docs/guides/image-generation) · [이용 조건](https://openai.com/policies/terms-of-use/) |

UI UX Pro Max, Impeccable, Taste Skill, Hallmark, Vercel Web Design Guidelines는 위 표의 고정 원본과 사용 조건을 조사한 **선택 후보**다. 이 RC의 근거에는 이들 각각의 제품 실행 결과나 생산성 측정이 없다. 설치 파일은 배포 대상에서 제외한다. [제품별 선택 절차](../workflows/design-development.md)

## UI 컴포넌트 라이브러리

기존 디자인 시스템의 토큰·컴포넌트·입력 동작부터 확인한다. 빈 부분이 있을 때만 제품 과업, 플랫폼·스택 호환성, 키보드·포커스, 테마 조정 비용, 의존성·라이선스와 유지보수 부담을 비교한다. 채택한 버전·원본과 조정한 범위를 프로젝트에 기록한다.

| 후보 | 사용 조건과 근거 |
| --- | --- |
| [shadcn/ui](https://ui.shadcn.com/docs) | 컴포넌트 소스를 제품에 포함해 조정·유지할 때 검토한다. 개별 생산성과 최종 제품 품질에 대한 기여는 미확정이다. |
| [Ant Design](https://ant.design/) · [Mantine](https://mantine.dev/) | React 환경에서 표·폼 등 필요한 구성 요소와 테마가 기존 업무 화면·디자인 시스템에 맞는지 확인할 후보다. 이 릴리스에서 제품 실행은 미검증이다. |
| [Bootstrap](https://getbootstrap.com/) | 기존 웹 스택에서 CSS 레이아웃·컴포넌트를 재사용할 때 검토한다. 이 릴리스에서 제품 실행은 미검증이다. |
| [Radix UI](https://www.radix-ui.com/primitives) | 표현을 직접 설계하며 대화상자·포커스 같은 기본 동작이 필요할 때 검토한다. 단독 도입 효과는 미검증이다. |
| 기타 라이브러리·플랫폼 기본 UI | 네이티브 앱이나 다른 웹 스택에서는 해당 플랫폼의 기존 시스템을 사용하거나 필요한 요소만 직접 구현할 수 있다. React와 특정 라이브러리는 공통 전제 조건이 아니다. |
