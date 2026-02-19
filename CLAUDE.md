# B Lab Team Monorepo

## 구조

Git submodule 기반 모노레포. 3개 프로젝트를 통합 관리한다.

| 디렉토리 | 저장소 | 설명 |
|-----------|--------|------|
| `backend/` | DShomin/blab-url-extractor | Python/FastAPI 백엔드 |
| `frontend/` | DShomin/blab-frontend | Next.js/Bun/Turborepo 프론트엔드 |
| `agent/` | DShomin/blab-autosearch | LLM Agent (backend + frontend) |

## Submodule 관리

- 각 submodule은 독립 저장소이며 `main` 브랜치를 추적한다
- submodule 내부 변경은 해당 저장소에서 commit/push 후, 루트에서 참조를 업데이트한다
- `git submodule update --remote --rebase`로 최신화
- 절대 루트 커밋에 submodule 내부 변경을 섞지 않는다

## Worktree 관리

- 워크트리 경로: `../blab-team-worktrees/<branch-name>/`
- 브랜치 규칙: `feature/<name>`, `fix/<name>`, `refactor/<name>`
- 워크트리 생성 후 반드시 `git submodule update --init --recursive` 실행
- 각 워크트리 내 submodule은 독립적으로 다른 브랜치를 checkout 할 수 있다

## 개발 환경

- **Python**: uv (패키지 관리 + 가상환경)
- **Node.js/Frontend**: bun
- **Task runner**: just (`Justfile` 참조)

## Skills

| 명령어 | 용도 |
|--------|------|
| `/monorepo` | submodule 추가/제거, worktree 생성/삭제 |
| `/sync` | 전체/개별 submodule 동기화 |
| `/run` | 각 프로젝트 dev/build/test 실행 |
| `/status` | 모노레포 전체 상태 확인 |

## 규칙

- 루트 레벨에 애플리케이션 코드를 작성하지 않는다
- 각 submodule의 CLAUDE.md를 우선 참조한다
- 하드코딩은 최소화한다
