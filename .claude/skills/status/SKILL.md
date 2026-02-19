# /status — 모노레포 상태 확인

모노레포의 전체 상태를 확인하는 skill.

## 전체 상태

```bash
just status
```

이 명령어는 다음을 출력한다:
1. 루트 git 상태 (변경된 파일)
2. submodule 상태 (현재 커밋 해시)
3. worktree 목록
4. 각 submodule의 최근 3개 커밋

## 개별 확인

### 루트 상태
```bash
git status
git log --oneline -5
```

### Submodule 상태
```bash
git submodule status
```

출력 해석:
- ` ` (공백): 정상 — 루트가 가리키는 커밋과 일치
- `+`: 수정됨 — submodule이 루트 참조와 다른 커밋에 있음
- `-`: 미초기화 — `git submodule update --init` 필요
- `U`: 충돌 — merge 충돌 해결 필요

### Worktree 목록
```bash
git worktree list
```

### 각 프로젝트 최근 커밋
```bash
git -C backend log --oneline -5
git -C frontend log --oneline -5
git -C agent log --oneline -5
```

### 브랜치 정보
```bash
git -C backend branch -vv
git -C frontend branch -vv
git -C agent branch -vv
```

## 문제 진단

submodule이 `+`로 표시되면:
```bash
# 루트 참조 업데이트
git add <submodule>
git commit -m "Update <submodule> reference"

# 또는 루트 참조로 되돌리기
git submodule update --init <submodule>
```
