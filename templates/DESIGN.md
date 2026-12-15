---
name: "Project name"
# Optional Google DESIGN.md alpha token map. Fill with project values before use.
# colors:
#   surface: "<CSS color>"
#   on-surface: "<CSS color>"
#   primary: "<CSS color>"
#   on-primary: "<CSS color>"
# typography:
#   body:
#     fontFamily: "<approved font stack>"
#     fontSize: "<CSS dimension>"
#     lineHeight: "<project line height>"
# rounded:
#   control: "<CSS dimension>"
# spacing:
#   element: "<CSS dimension>"
# components:
#   button-primary:
#     backgroundColor: "{colors.primary}"
#     textColor: "{colors.on-primary}"
#     rounded: "{rounded.control}"
---

# DESIGN.md

새 UI 방향을 정할 때 **필수** 항목은 기존 설계 시스템·코드 링크로도 충족할 수 있다. 기존 화면의 작은 변경은 영향받는 항목만 사용한다. **선택**은 제품에 해당할 때 작성한다. 값이 열려 있으면 결정할 사람과 기준을 적는다. YAML 주석은 프로젝트가 Google 토큰 형식을 채택할 때 실제 값으로 채운다. 형식 적합성은 값을 모두 채운 프로젝트 문서에서 확인한다. [Google DESIGN.md 명세](https://github.com/google-labs-code/design.md/blob/main/docs/spec.md)

## Overview

### Design Overview · 필수

제품의 핵심 사용 상황, 첫 번째로 만들 화면, 사용자가 화면에서 가장 먼저 할 행동을 한 문단으로 적는다.

- 대표 과업과 조작 순서, 화면·상태별 시각 합격 기준, 화면 간에 유지할 규칙, 재사용할 컴포넌트·합성 데이터 경로를 적는다.
- 제공된 디자인 시스템이 있으면 원본 경로·버전과 적용할 값·규칙을 아래 해당 항목에 연결한다. 제외·충돌이 있으면 원래 규칙 → 제품 적용안 → 이유와 필요한 승인 근거를 적는다.
- 대표 흐름의 한 가지 주 생성 경로(기존 승인 화면 재사용·Stitch·직접 실행 시안·승인된 대체 방법)와 선택 이유, 검토 방법을 적는다. 추가 스킬을 썼다면 해결할 구체적 문제, 실제 호출·산출물과 적용 근거만 연결한다. 사용하지 않는 도구의 목록이나 별도 평가서를 만들지 않는다.
- Stitch를 썼으면 프로젝트와 기준 화면 식별자를 연결한다. 기존 승인 시안은 그대로 연결하고 신규 방향은 대표 흐름 검토와 필요한 결정 후 승인 화면·상태·버전과 근거를 채운다. QA.md의 실제 렌더와 비교할 수 있게 한다.

### Design Principles · 필수

화면 설계 결정에 실제로 쓰일 원칙을 2–4개 적는다. 각 원칙에 대표 화면에서 확인할 한 가지 행동을 붙인다.

### Target Users · 필수

주 사용자, 사용 환경과 기기, 반복 작업, 접근성에 영향을 주는 제약을 적는다.

### Visual Identity · 필수

제품이 지향하는 고유 인상과 사용자 과업에 맞는 정보 밀도·시각적 강조·조작 피드백을 정한다. 제공 시스템을 그대로 적용하거나 레퍼런스를 닮는 것만으로 합격 처리하지 않도록 실제로 관찰할 기준을 적는다. 브랜드 자산을 쓸 때는 보유 경로와 사용 조건을 적는다.

## Colors

### Color System · 필수

캔버스·표면·텍스트·보조 텍스트·경계·주 행동·포커스의 의미 토큰과 색상 값을 연결한다. 상태 색은 용도와 텍스트 조합을 적는다. 각 테마의 색이 다르면 테마별로 기록한다.

## Typography

### Typography · 필수

승인된 폰트와 폴백을 정한다. 제목·본문·보조 텍스트·입력 라벨의 크기, 굵기, 줄높이와 적용 위치를 적는다. 긴 문자열과 주요 지원 언어에서 잘림을 확인한다.

## Layout

### Spacing System · 필수

간격 토큰과 단위를 정하고, 그룹 내부·그룹 사이·컨테이너 여백이 어떤 단계에 해당하는지 적는다.

### Layout and Grid · 필수

대표 화면의 본문 폭, 열 배치, 탐색·헤더·본문 순서와 스크롤 영역을 정한다.

### Responsive Design · 필수

내용이 바뀌는 폭에서 열·탐색·오버플로를 어떻게 처리할지 적는다. 가로 스크롤이 필요한 데이터가 있으면 해당 영역과 사용 방법을 기록한다.

## Elevation & Depth

### Elevation and Shadow · 선택

기본 표면, 떠 있는 메뉴·대화상자처럼 분리가 필요한 층을 정하고 경계선·그림자·오버레이의 역할을 짝짓는다.

## Shapes

### Border and Radius · 필수

입력, 버튼, 카드, 알림에 적용할 선 굵기와 모서리 기준을 적는다. 포커스 표시가 모서리에서 잘리지 않는지 확인한다.

## Motion & Micro-interaction

### Interaction and Motion · 선택

상태 변화의 원인과 지속 시간, 이징, 피드백 방법을 정한다. 모션을 도입하면 `prefers-reduced-motion`에 맞춘 동작도 명시한다.

## Components

### UI Components · 필수

대표 화면에 쓰이는 컴포넌트, 구성 요소, 공통 변형과 구현 경로를 적는다. 전체 사전은 필요한 범위에서 별도 참조로 연결한다.

### Component States · 필수

Component마다 실제로 존재하는 상태를 선택하고, 외형과 입력 동작을 함께 정의한다.

| 상태 | 기록할 내용 |
| --- | --- |
| Default | 초기 외형, 정상 동작, 기본 접근성 이름 |
| Hover | 포인터 피드백과 모바일 대체 |
| Active | 누르는 순간 또는 선택 상태의 지속 여부와 표시 |
| Focus | 키보드 포커스 표시와 이동 순서 |
| Disabled | 동작 차단, 비활성 조건, 필요할 때 그 이유를 알리는 방법 |
| Loading | 진행 표시, 중복 입력 방지, 종료 시 상태 전환 |
| Empty | 결과가 없는 이유와 가능한 다음 행동 |
| Error | 메시지와 오류 입력 연결, 데이터 보존, 재시도 또는 수정 |
| Success | 완료 확인, 결과 표시, 필요시 보조기기 상태 알림 |

### Accessibility · 필수

키보드 탐색, 보이는 포커스, 시맨틱 구조, 레이블과 오류 안내, 색 외 보조 수단을 대표 화면에서 확인한다. WCAG 2.2 AA의 일반 텍스트 4.5:1과 큰 텍스트 3:1을 기준으로 실제 조합을 확인한다. 키보드만으로 주요 작업을 완료하고 확대·긴 텍스트·터치 화면을 점검한다. [WCAG 텍스트 대비](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html)

### Design Tokens and Implementation · 필수

값을 편집하는 원본 하나를 정한다. YAML을 원본으로 삼으면 CSS 변수나 선택한 도구의 형식으로 변환한다. 기존 코드가 원본이면 문서에는 매핑과 적용 규칙을 기록하고, 필요 시 YAML을 생성한다. 아래 한 행을 실제 이름과 경로로 바꾸고 사용 토큰만 추가한다.

| 의미 | 원본 키 | 코드 매핑 | 적용과 확인 |
| --- | --- | --- | --- |
| 주 행동 배경 | `colors.primary` | `--color-action` | 주 버튼의 계산된 배경색을 원본과 비교 |

## Do's and Don'ts

### Do and Don't · 필수

디자인이 흐트러지기 쉬운 사용 예시를 짝으로 적는다. 각 예시는 적용할 토큰, 레이아웃 또는 상호작용 기준과 연결한다.

### Design References · 신규 UI 제품·대규모 리디자인 필수

실제로 본 상용 서비스 화면마다 서비스명·화면·상태, URL 또는 캡처 경로, 조회일, 확인 가능한 버전·사용 조건을 적는다. 관찰한 시각적 특징 → 채택·제외 이유 → 대표 화면에서 확인할 합격 기준을 연결한다. 적합한 Awesome DESIGN.md 자료를 읽었다면 채택 원리와 실제 화면의 관계를 연결한다. 해당 후보가 없으면 이유와 대신 사용한 근거를 적는다. 사용한 참고 문서는 출처와 확인된 SHA 또는 버전을 남긴다.
