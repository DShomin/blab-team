# B Lab Team Monorepo

B Lab 프로젝트의 3개 저장소를 통합 관리하는 모노레포.

## 프로젝트 구성

| 디렉토리 | 저장소 | 설명 |
|-----------|--------|------|
| `backend/` | [blab-url-extractor](https://github.com/DShomin/blab-url-extractor) | Python/FastAPI 백엔드 |
| `frontend/` | [blab-frontend](https://github.com/DShomin/blab-frontend) | Next.js 프론트엔드 |
| `agent/` | [blab-autosearch](https://github.com/DShomin/blab-autosearch) | LLM Agent (backend + frontend) |

## 시작하기

### Clone

```bash
git clone --recurse-submodules https://github.com/<org>/blab-team.git
cd blab-team
just init
```

이미 clone한 경우:

```bash
git submodule update --init --recursive
```

### 주요 명령어

```bash
just status          # 모노레포 상태 확인
just sync            # 전체 submodule 최신화
just run-backend     # 백엔드 실행
just run-frontend    # 프론트엔드 실행
```

전체 명령어는 `just --list` 참조.

## Worktree 사용

독립 작업 공간이 필요할 때 worktree를 사용한다.

```bash
just worktree-new feature/my-feature   # worktree 생성
just worktree-rm feature/my-feature    # worktree 제거
```

## 개발 환경

- **Python**: [uv](https://docs.astral.sh/uv/)
- **Node.js**: [Bun](https://bun.sh/)
- **Task Runner**: [just](https://just.systems/)
