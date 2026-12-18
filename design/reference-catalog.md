# 디자인 레퍼런스 카탈로그

[디자인 개발 절차](../workflows/design-development.md)에 쓸 조사 출발점이다. 목록 밖의 서비스도 포함해 핵심 과업과 사용 환경이 가까운 사례를 고른다. 개수는 정하지 않는다.

실제 서비스에서는 사용자가 무엇을 먼저 보고, 어디에서 비교·결정하며, 실패하면 어떻게 돌아오는지 확인한다. 공개 화면에서 보지 못한 로그인 이후 동작은 추정으로 구분한다. 아래 자료는 같은 과업의 설계 원리를 해석할 때 사용한다.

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
