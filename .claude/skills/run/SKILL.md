# /run — 프로젝트 빌드/실행

각 프로젝트의 개발 서버, 빌드, 테스트를 실행하는 skill.

## Backend (Python/FastAPI)

```bash
just run-backend      # uvicorn 개발 서버
just test-backend     # pytest 실행
```

수동:
```bash
cd backend
uv run uvicorn main:app --reload
uv run pytest
```

## Frontend (Next.js/Bun/Turborepo)

```bash
just run-frontend     # bun dev 서버
just test-frontend    # vitest 실행
just build-frontend   # 프로덕션 빌드
```

수동:
```bash
cd frontend
bun install
bun dev
bun run test
bun run build
```

## Agent Backend (Python/FastAPI)

```bash
just run-agent-backend    # uvicorn 개발 서버
just test-agent-backend   # pytest 실행
```

수동:
```bash
cd agent/backend
uv run uvicorn src.main:app --reload
uv run pytest
```

## Agent Frontend (Next.js)

```bash
just run-agent-frontend   # npm dev 서버
```

수동:
```bash
cd agent/frontend
npm install
npm run dev
```

## 전체 테스트

```bash
just test-all    # backend + frontend + agent-backend 테스트
```

## 환경 요구사항

| 프로젝트 | 패키지 매니저 | 런타임 |
|----------|-------------|--------|
| backend | uv | Python |
| frontend | bun | Node.js |
| agent/backend | uv | Python |
| agent/frontend | npm | Node.js |
