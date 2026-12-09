# AI Development Harness

AI 기반 1인 풀스택 개발을 위한 행동 지침, 승인 정책, 프로젝트 템플릿과 QA 절차를 제공한다. 메인 에이전트가 기획부터 검증까지 작업을 연결하며, 새 프로젝트는 서비스 기획 결과와 현재 단계부터 시작한다.

## Quick Start

1. Harness 1.0.0 문서에 접근할 수 있는 상태에서 서비스 기획서, 작업할 프로젝트 폴더, 현재 단계와 승인 범위를 준비한다.
2. Codex App에서 대상 프로젝트 폴더를 열고 시작 프롬프트의 입력란을 채워 새 채팅에 전달한다. [신규 프로젝트 시작 프롬프트](prompts/new-project.md)
3. 초기화 절차에 따라 프로젝트 AGENTS.md·QA.md와 공통 정책 사본을 준비한다. 초기화가 끝나면 현재 단계에 맞춰 기획·설계·구현·통합 검증을 이어간다. 기능은 사용자 작업 단위의 Vertical Slice로 개발한다. [초기화 절차](workflows/project-bootstrap.md) · [개발 생명주기](workflows/development-lifecycle.md)

## 도구와 환경 준비

기본 환경은 Codex App과 Git으로 준비한다. Superpowers는 설계·구현·검증에 적용할 스킬을 확인해 사용하고, 디자인·QA 도구는 프로젝트 범위에 맞춰 선택한다.

| 구성 | 준비와 용도 |
| --- | --- |
| Codex App | 기본 실행 환경이다. 필요한 경우 승인된 설치 채널에서 App을 준비한다. App에서 대상 프로젝트 폴더를 열고 적용 지침, Git 루트, 실효 쓰기 범위와 사용 가능한 모델을 확인한다. |
| Superpowers | 개발 방법론이다. Codex의 플러그인 목록에서 승인된 Superpowers를 활성화하고 새 채팅의 스킬 목록에서 필요한 스킬과 버전을 확인한다. 스킬은 작업 영향과 승인된 범위에 맞춰 적용한다. |
| Git | Harness 로컬 기준선과 프로젝트의 승인된 버전 관리에 사용한다. `git --version`과 `git rev-parse --show-toplevel`로 설치 및 대상 저장소를 확인한다. 새 폴더에서 저장소가 없다는 결과는 초기화 판단에 사용한다. |
| 프로젝트 런타임·QA 도구 | 서비스 요구, 보안·데이터 경계, 운영 비용을 기준으로 기술 스택을 정한다. 실행 파일·버전·고정 파일을 기록하고 필요한 설치는 승인 범위에서 수행한다. Codex 번들 도구의 버전과 용도는 별도로 확인한다. |
| Awesome DESIGN.md | UI 레퍼런스가 필요할 때 사용한다. 카탈로그에서 서비스 유형에 맞는 원리를 골라 출처·조회일·리비전·사용 조건과 도입 근거를 기록한다. 프로젝트 DESIGN.md에는 채택한 원리, 토큰 원본과 대표 화면을 적어 구현과 QA의 기준으로 삼는다. [레퍼런스 카탈로그](design/reference-catalog.md) · [디자인 절차](workflows/design-development.md) |
| 선택 도구 | Figma는 디자인 협의나 라이브러리 연계, 브라우저 도구와 보조기기는 프로젝트 QA에 맞춰 선택한다. 독립 조사·리뷰에는 Subagent, 별도 체크아웃에서 작업·실험을 격리할 때는 Git Worktree를 검토하고 승인된 범위에서 사용한다. |

이 문서 묶음은 프로젝트 런타임이나 클라우드 서비스를 요구하지 않는다. 서비스 실행과 QA에 필요한 도구는 프로젝트가 선택한다.

## 기존 프로젝트에 적용

1. 기존 프로젝트의 AGENTS.md, 기획·설계 문서, 기술 스택, 실행·검증 명령과 작업 중 변경을 확인한다. 완료된 단계를 기준으로 다음 작업과 승인 범위를 정한다. [개발 생명주기](workflows/development-lifecycle.md)
2. 기존 지침과 Harness 정책을 비교하고 승인된 항목만 병합한다. 프로젝트 내부에 공통 정책 사본과 출처를 기록하고, 기존 QA와 실제 상대 링크를 점검한다. 환경이 바뀌면 영향을 받는 준비와 검증을 다시 확인한다. [초기화 및 정책 사본 갱신 절차](workflows/project-bootstrap.md)

공통 운영·QA 정책은 `policies/`에 있으며, `templates/`에는 프로젝트 지침·QA 양식과 [PRD](templates/PRD.md), [DESIGN.md](templates/DESIGN.md), [아키텍처](templates/ARCHITECTURE.md) 양식이 있다.

## 지침과 승인

- [Harness AGENTS.md](AGENTS.md)는 이 저장소 작업에 적용한다. 프로젝트의 AGENTS.md는 해당 프로젝트의 스택, 명령, 디자인·QA와 로컬 공통 정책을 연결한다. [프로젝트 지침 양식](templates/AGENTS.md)
- 전역 AGENTS.md는 여러 작업에 공통 행동 원칙을 제공할 때 선택한다. 전역 적용 여부와 관계없이 각 프로젝트는 내부의 공통 정책 사본을 참조한다. [전역 지침 후보](templates/global-AGENTS.md)는 별도 사용자 승인 후 적용할 수 있다. 프로젝트별 지침과 로컬 정책 배치는 [초기화 절차](workflows/project-bootstrap.md)를 따른다.
- 유형 A는 관련 확인, B는 적합한 테스트 우선 검증과 리뷰, C는 설계 승인·독립 리뷰·통합 검증과 최종 사용자 승인을 적용한다. 업무 승인과 런타임 권한을 모두 확인한다. 주요 요구·설계·보안·데이터 변경, 원격 반영 및 운영 변경은 해당 대상에 대한 승인이 필요하다. [운영 정책](policies/agent-operation.md)

## 모델과 스킬 선택

| 작업 | 개발 모델 기준 |
| --- | --- |
| 구현·테스트·일반 리뷰 | GPT-6.2 Sol High |
| 단순 반복 확인 또는 정리 | GPT-6.2 Sol Medium |
| 주요 설계·고난도 독립 리뷰 | GPT-6.2 Astra High |

실제 세션의 선택지와 작업 위험에 맞춰 모델을 선택한다. 메인 에이전트가 통합과 완료 검증을 맡는다. Superpowers는 미결정 설계, 단일 계획, TDD, 원인 분석, 리뷰와 증거 기반 완료 절차에 적용한다. [개발 생명주기](workflows/development-lifecycle.md)

## 품질 기준과 검증 자료

필요한 단위·통합·E2E·접근성·보안·데이터 검사를 실제 요구와 연결한다. 필수 FAIL 또는 UNVERIFIED가 있으면 검증 완료와 배포 가능 판정을 보류한다. 실행 명령과 증거를 남기고 구현·검증·리뷰·배포 상태를 각각 기록한다. [공통 QA 정책](policies/quality-assurance.md) · [프로젝트 QA 양식](templates/QA.md)

PHASE 00-H의 최소 프로젝트 검사에서는 문서 9개와 내부 상대 링크 19개를 확인했고, 공통 정책 사본 3개의 SHA-256이 원본과 일치했다. 이 검사에서 새 Codex 채팅의 프로젝트 지침 자동 인식은 UNVERIFIED다. Fieldwork 검증 결과와 한계는 별도로 기록돼 있으며 원본 실행 증거는 로컬 아카이브에서 열람할 수 있다. [Harness 검증 요약](docs/harness-validation-summary.md)

## 버전 및 정책 갱신

기준 릴리스와 변경 근거는 [CHANGELOG](CHANGELOG.md)에 기록한다. 정책을 고칠 때는 영향받는 원칙·시나리오·완료 기준을 검토하고 문서·내부 링크를 확인한 뒤 승인된 로컬 커밋으로 남긴다. 프로젝트는 영향 검토 후 선택한 리비전의 사본, 출처와 해시를 함께 갱신한다. 전역 설치와 새 채팅 검증은 별도 결정이다. [정책 사본 갱신 절차](workflows/project-bootstrap.md)
