# 디자인 레퍼런스 카탈로그

조회일은 **2026-12-08 KST**다. 각 행은 실제 읽은 Awesome DESIGN.md의 제3자 분석을 요약한다. 표의 정보 밀도 평가는 이 파일럿에서 분석 문서의 화면 묘사를 읽고 판단한 값이다. 브랜드 원본 화면이나 네이티브 앱의 측정치는 포함하지 않았다. [컬렉션과 파일 구조](https://github.com/VoltAgent/awesome-design-md)

## 선정 기준

1. **업무와 화면을 일치시킨다.** 반복 데이터 입력·탐색을 설계할 때는 데이터 밀도와 레이아웃의 안정성을 본다. 방문자가 제품을 처음 이해해야 할 때는 스크롤 순서, 설명과 주요 행동의 명확성을 본다.
2. **정보 밀도를 비교한다.** 제목의 우선순위, 반복 행의 구분, 보조 문구의 대비, 필터와 상태 처리, 좁은 폭의 동작을 실제 서비스의 대표 데이터 기준으로 읽는다.
3. **재사용할 원리를 기술한다.** 색의 역할, 제목 계층, 열 배치, 컴포넌트 상태를 프로젝트 용어로 다시 적는다. 자체 색상·글꼴·아이콘을 정하고, 브랜드 특유의 시각 표현과 상품 자산의 사용 조건은 별도로 확인한다.
4. **출처와 권리를 고정한다.** 같은 화면 유형에 가장 맞는 레퍼런스 한 개를 중심에 둔다. 파일 경로·조회일·확인 가능한 커밋을 적고 문서별 권리를 먼저 확인한다. 자료를 복사할 필요가 없으면 원리 요약과 링크로 남긴다.

## 서비스 유형별 후보

| 유형 · 후보 | 철학과 정보 밀도 | 색상과 타이포그래피 | 레이아웃과 주요 컴포넌트 | 적용 조건과 원본 |
| --- | --- | --- | --- | --- |
| B2B SaaS · Stripe | 금융 인프라를 기술적으로 설명하면서 제품 신뢰를 구축한다. 마케팅은 중간 밀도, 금액·데이터 영역의 밀도는 높다. | 깊은 네이비·인디고와 히어로 메시, 가는 Söhne 계열 제목과 고정폭 숫자를 기술한다. | 큰 소개 섹션과 밝은 카드, 짧은 알약 버튼. 분석에는 어두운 대시보드 방향도 있다. | 복잡한 B2B 제품의 메시지와 정량 정보 위계에 적합하다. 자체 폰트와 행동 색을 정하고 동작 UI에서 마케팅 밀도를 낮춘다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/stripe/DESIGN.md) |
| 관리자·업무 관리 · Linear | 정밀한 도구 느낌, 높은 밀도와 정제된 강조를 묘사한다. | 어두운 표면과 밝은 본문, 제한적 보랏빛 강조, 간격을 좁힌 자체 산세리프 제목. | 얇은 경계로 표면을 나누고 컴팩트한 버튼·제품 예시·그리드를 정렬한다. | 반복 작업의 읽기 순서와 표면 구분에 적합하다. 커뮤니티가 주로 마케팅·제품 예시를 분석했으므로 관리자 테이블과 상태는 직접 검증한다. TEST B의 주 레퍼런스다. [원본](https://github.com/VoltAgent/awesome-design-md/blob/fcc70284932276d085f01ef9f83edde90b1258cb/design-md/linear.app/DESIGN.md) |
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

00-D의 TEST B는 Linear 분석에서 낮은 장식 밀도, 정렬, 제한된 강조를 참고했다. Fieldwork는 따뜻한 바탕, 짙은 청록 탐색, 시스템 글꼴과 자체 접근성 기준으로 구현했다. [검증 요약과 로컬 사례 위치](../docs/harness-validation-summary.md)
