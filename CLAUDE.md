# 이 레포에 대해 (Claude가 먼저 읽을 것)

사용자는 한국어로 대화합니다. 이 레포는 클로드 영상 편집 스킬을 모아 두고, 다른 컴퓨터에서도 같은 환경을 바로 만들기 위한 곳입니다.

## 지금까지 한 일

- 출처: lazyowen.com/guides/claude-video-editing-skills-top10 (영상 편집 스킬 Top 10)
- 그중 실제 스킬인 7개(스킬 36개)를 `.claude/skills/`에 넣어 두었습니다. 이 레포를 열면 자동으로 불러옵니다.
  - Ghost Editor (`ghost-editor`), Motion Skills (10개), FFmpeg Skill, REA Video, Claude YouTube, HyperFrames (9개), Three.js Skills (13개)
  - MotionClone(연구용 코드, NVIDIA GPU 필요), OpenMontage(프로젝트 통째로 씀), Awesome 목록(링크 모음)은 스킬이 아니라 넣지 않았습니다.
- 각 항목 설명과 Mac 설치 명령: `VIDEO-SKILLS.md`
- 원본 라이선스: `.claude/skills/_licenses/`
- 사용자의 Mac(261203ui-MacBookPro)은 클라우드 세션에서 연결이 안 돼서, Mac 설치는 사용자가 직접 실행해야 합니다.

## Mac에 전부 설치하기

`install-video-skills-mac.sh` 가 1~10번을 `~/.claude/skills/`에 설치합니다. 이미 있는 폴더는 건너뜁니다.
**주의: 이 스크립트는 아직 한 번도 끝까지 시험해 보지 못했습니다.** 처음 실행할 때 결과를 함께 확인하세요.

```bash
bash install-video-skills-mac.sh
```

- 다시 덮어쓰기: `FORCE=1 bash install-video-skills-mac.sh`
- OpenMontage까지: `WITH_OPENMONTAGE=1 bash install-video-skills-mac.sh`
- Homebrew가 없으면 https://brew.sh 부터 설치

## Ghost Editor 세팅

공식 설치 문서: `.claude/skills/ghost-editor/docs/INSTALL.md`. 상태 점검은 항상 이것부터:

```bash
bash .claude/skills/ghost-editor/scripts/doctor.sh
```

`MISS` 줄 끝에 고치는 명령이 나옵니다. 지금까지 확인한 것:

- Mac: `brew install ffmpeg node openai-whisper`, `pip3 install --user numpy opencv-python pillow google-genai`
- 클라우드(Linux) 세션: `pip install --break-system-packages openai-whisper opencv-python-headless google-genai` 로 whisper·opencv·google-genai 설치 성공 (2026-12-11). 클라우드 컨테이너는 세션마다 새로 만들어지므로 새 세션에서는 다시 설치해야 합니다.
- 효과음·음악 받기(아직 끝까지 못 함): `python3 .claude/skills/ghost-editor/scripts/library_restore.py`
- Gemini 키(무료, 권장): aistudio.google.com/apikey 에서 받아 `.claude/skills/ghost-editor/.env` 에 `GEMINI_API_KEY=...` 로 저장. `.env`는 gitignore 되어 있으니 절대 커밋하지 말 것.
- 렌더는 Mac(Apple Silicon) 기준으로 만들어졌고 Linux는 공식적으로 시험되지 않았습니다.

## 스킬 업데이트

`.claude/skills/` 안의 파일은 2026-12-11에 각 GitHub 레포에서 복사한 것입니다. 최신으로 바꾸려면 원본 레포(`VIDEO-SKILLS.md`의 링크)를 다시 받아 같은 폴더를 덮어쓰세요.
