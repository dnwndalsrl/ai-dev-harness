# Codex에서 Google Stitch MCP 연결하기

Stitch는 선택 사항이다. 설정 변경과 인증은 허용된 계정·환경에서만 진행한다. 이미 연결했다면 아래 읽기 전용 조회로 확인한다. 대표 시안 생성과 대체 방법은 [디자인 개발 절차](../../workflows/design-development.md)를 따른다.

## API 키 설정

[Stitch](https://stitch.withgoogle.com/)의 Settings → API Keys에서 키를 준비한다. Codex의 사용자 설정(`~/.codex/config.toml`)이나 해당 MCP 설정 화면에서 서버 이름은 `stitch`, 전송 방식은 Streamable HTTP, URL은 `https://stitch.googleapis.com/mcp`로 지정한다. 기존 항목이 있으면 중복 등록하지 않고 아래 **한 가지** 방식만 사용한다.

### 환경변수 방식 · 권장

Codex를 실행하는 환경의 `STITCH_API_KEY`에 실제 키를 안전하게 설정한다. 환경변수 기반 HTTP 헤더의 이름은 `X-Goog-Api-Key`, 값은 **변수명** `STITCH_API_KEY`다. 사용자 설정 파일에서는 다음과 같이 작성한다.

```toml
[mcp_servers.stitch]
url = "https://stitch.googleapis.com/mcp"
env_http_headers = { "X-Goog-Api-Key" = "STITCH_API_KEY" }
```

환경변수를 설정한 뒤에는 해당 변수를 읽을 수 있는 환경에서 Codex를 다시 시작한다.

### HTTP 헤더 직접 입력 방식

사용자 전용 설정에 키 저장이 허용된 경우에만 일반 HTTP 헤더(`http_headers`)의 이름에 `X-Goog-Api-Key`, 값에 **실제 키**를 직접 입력한다. 여기에 `STITCH_API_KEY`라고 쓰면 그 문자열이 그대로 전송된다. Bearer 토큰 입력란은 사용하지 않는다.

키는 저장소·프로젝트 설정·요청문·대화·로그·캡처에 남기지 않는다. [Google의 Stitch MCP 설정 예시](https://github.com/google-labs-code/stitch-skills/blob/main/README.md) · [Codex MCP 설정](https://developers.openai.com/codex/mcp/)

## 실제 프로젝트 조회로 인증 확인

프로젝트 조회가 허용된 계정에서 설정을 반영한 뒤 다음과 같이 요청한다.

> Stitch MCP의 `list_projects`로 내 프로젝트를 한 건까지 조회해 주세요. 프로젝트 이름·ID와 키는 출력하지 말고 조회 성공 여부와 결과 유무만 알려 주세요. 생성·수정은 하지 마세요.

서버나 도구 목록이 보이는 것만으로는 인증을 확인할 수 없다. 실제 호출이 오류 없이 프로젝트 목록을 반환하면 조회 인증에 성공한 것이다. 빈 목록은 조회 성공과 대상 프로젝트 접근을 구분해 기록한다. 특정 프로젝트 접근은 허용된 경우 `get_project`의 `name`에 `projects/<프로젝트 ID>`를 지정해 확인한다.

인증·권한 오류가 나면 키를 출력하지 말고 헤더 종류, 실행 환경의 변수 전달, 키 유효성, 대상 계정과 접근 권한을 확인한 뒤 같은 조회를 다시 시도한다. 조회 성공만으로 외부 자료 전송·프로젝트 생성·시안 생성·비용 사용을 승인하지 않는다.
