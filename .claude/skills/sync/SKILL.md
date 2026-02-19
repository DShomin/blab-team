# /sync — 프로젝트 간 동기화

submodule을 원격 저장소의 최신 상태로 동기화하는 skill.

## 전체 동기화

모든 submodule을 최신 상태로 업데이트:

```bash
just sync
# 또는
git submodule update --remote --rebase
```

## 개별 동기화

특정 submodule만 업데이트:

```bash
just sync-one backend
just sync-one frontend
just sync-one agent
```

## 동기화 후 루트 커밋

submodule 참조가 변경되면 루트에서 커밋:

```bash
git add backend frontend agent
git commit -m "Update submodule references"
```

## Worktree 동기화

특정 worktree 내 submodule 동기화:

```bash
cd ../blab-team-worktrees/<branch-name>
git submodule update --remote --rebase
```

## 충돌 해결

submodule rebase 중 충돌 발생 시:

```bash
cd <submodule-dir>
# 충돌 해결 후
git rebase --continue
```

## 주의사항

- 동기화 전 작업 중인 변경사항을 commit 또는 stash
- `--rebase` 정책을 사용하므로 로컬 커밋이 원격 위에 재배치됨
- submodule 내부 변경은 해당 저장소에서 push 후 동기화
