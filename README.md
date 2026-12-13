# 클로드 영상 편집 스킬 모음

Claude Code에서 쓰는 영상 편집 스킬을 한곳에 모아 둔 레포입니다. 출처는 lazyowen.com의 "클로드 편집 스킬 Top 10"입니다.

## 들어 있는 것

| 파일·폴더 | 내용 |
|---|---|
| `.claude/skills/` | 스킬 36개. 이 레포를 Claude Code로 열면 자동으로 불러옵니다 |
| `VIDEO-SKILLS.md` | Top 10 각각의 설명, 설치 상태, Mac 설치 명령 |
| `install-video-skills-mac.sh` | Mac의 `~/.claude/skills/`에 한 번에 설치하는 스크립트 (아직 끝까지 시험해 보지 못함) |
| `CLAUDE.md` | Claude가 매번 먼저 읽는 메모. 지금까지 한 일과 남은 일 |

## 다른 컴퓨터에서 쓰기

```bash
git clone https://github.com/lyo2606/desktop-tutorial.git
```

```bash
cd desktop-tutorial
```

이 폴더에서 Claude Code를 열면 스킬과 `CLAUDE.md`가 바로 적용됩니다. 모든 폴더에서 쓰려면 Mac에서 아래 명령을 실행하세요.

```bash
bash install-video-skills-mac.sh
```
