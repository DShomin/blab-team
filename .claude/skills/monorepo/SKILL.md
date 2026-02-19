# /monorepo — Submodule & Worktree 관리

모노레포의 submodule과 worktree를 관리하는 skill.

## Submodule 추가

새 submodule을 추가할 때:

```bash
git submodule add -b main <repo-url> <directory>
git config submodule.<directory>.update rebase
git add .gitmodules <directory>
git commit -m "Add submodule: <directory>"
```

## Submodule 제거

```bash
git submodule deinit -f <directory>
git rm -f <directory>
rm -rf .git/modules/<directory>
git commit -m "Remove submodule: <directory>"
```

## Worktree 생성

새 브랜치와 함께 worktree를 생성:

```bash
just worktree-new <branch-name>
```

수동으로:

```bash
git worktree add ../blab-team-worktrees/<branch-name> -b <branch-name>
cd ../blab-team-worktrees/<branch-name>
git submodule update --init --recursive
```

## Worktree 제거

```bash
just worktree-rm <branch-name>
```

## Worktree 목록

```bash
just worktree-list
# 또는
git worktree list
```

## 주의사항

- 워크트리 경로는 항상 `../blab-team-worktrees/` 아래에 생성
- 브랜치 네이밍: `feature/<name>`, `fix/<name>`, `refactor/<name>`
- worktree 생성 후 반드시 `git submodule update --init --recursive` 실행
- 같은 브랜치로 두 개의 worktree를 만들 수 없음
