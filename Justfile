# B Lab Team Monorepo Task Runner

set dotenv-load := false

worktree_dir := "../blab-team-worktrees"

# 전체 환경 초기화 (클론 후 최초 1회)
init:
    git submodule update --init --recursive
    @echo "Submodules initialized."

# 전체 submodule 최신화
sync:
    git submodule update --remote --rebase
    @echo "All submodules synced to latest."

# 개별 submodule 최신화
sync-one name:
    git -C {{name}} pull --rebase
    @echo "{{name}} synced."

# 모노레포 상태 출력
status:
    @echo "=== Git Status ==="
    git status --short
    @echo ""
    @echo "=== Submodule Status ==="
    git submodule status
    @echo ""
    @echo "=== Worktrees ==="
    git worktree list
    @echo ""
    @echo "=== Recent Commits (per submodule) ==="
    @for dir in backend frontend agent; do \
        echo "--- $dir ---"; \
        git -C $dir log --oneline -3 2>/dev/null || echo "  (not initialized)"; \
    done

# worktree 생성 + submodule init
worktree-new branch:
    git worktree add "{{worktree_dir}}/{{branch}}" -b "{{branch}}"
    cd "{{worktree_dir}}/{{branch}}" && git submodule update --init --recursive
    @echo "Worktree created at {{worktree_dir}}/{{branch}}"

# 기존 브랜치로 worktree 생성
worktree-attach branch:
    git worktree add "{{worktree_dir}}/{{branch}}" "{{branch}}"
    cd "{{worktree_dir}}/{{branch}}" && git submodule update --init --recursive
    @echo "Worktree attached at {{worktree_dir}}/{{branch}}"

# worktree 제거
worktree-rm branch:
    git worktree remove "{{worktree_dir}}/{{branch}}" --force
    @echo "Worktree removed: {{branch}}"

# worktree 목록
worktree-list:
    git worktree list

# Backend (Python/FastAPI)
run-backend:
    cd backend && uv run uvicorn main:app --reload

test-backend:
    cd backend && uv run pytest

# Frontend (Next.js/Bun)
run-frontend:
    cd frontend && bun install && bun dev

test-frontend:
    cd frontend && bun run test

build-frontend:
    cd frontend && bun run build

# Agent Backend (Python/FastAPI)
run-agent-backend:
    cd agent/backend && uv run uvicorn src.main:app --reload

test-agent-backend:
    cd agent/backend && uv run pytest

# Agent Frontend (Next.js)
run-agent-frontend:
    cd agent/frontend && npm install && npm run dev

# 전체 테스트
test-all: test-backend test-frontend test-agent-backend
