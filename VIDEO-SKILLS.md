# 클로드 영상 편집 스킬 Top 10: 설치 현황

출처: lazyowen.com/guides/claude-video-editing-skills-top10 (2026-12-11 기준 각 레포 최신 버전)

이 레포의 `.claude/skills/`에 스킬 36개가 들어 있습니다. 이 레포를 열고 Claude Code를 실행하면 자동으로 불러옵니다.

| # | 이름 | 상태 | 이 레포 안의 스킬 폴더 |
|---|------|------|------------------|
| 1 | Ghost Editor | ✅ 설치함 (렌더는 Mac 필요) | `ghost-editor` |
| 2 | Motion Skills | ✅ 설치함 | `animated-infographic`, `animation-principles`, `chart-animation`, `explainer-video`, `javascript-animation`, `lower-thirds`, `motion-art-direction`, `remotion-video`, `repo-launch-video`, `talking-head-b-roll` |
| 3 | FFmpeg Skill | ✅ 설치함 (FFmpeg 6.1+, Python 3.10+ 필요) | `ffmpeg-skill` |
| 4 | MotionClone | ⚠️ 스킬이 아님 (연구용 코드, NVIDIA GPU 필요) | 없음 |
| 5 | REA Video | ✅ 설치함 (`pip install` CLI 필요) | `rea-video` |
| 6 | Claude YouTube | ✅ 설치함 | `claude-youtube` |
| 7 | HyperFrames | ✅ 설치함 | `hyperframes`, `hyperframes-cli`, `hyperframes-registry`, `media-use`, `remotion-to-hyperframes`, `reverse-any-video`, `slideshow`, `figma`, `style-sampling` |
| 8 | Three.js Skills | ✅ 설치함 | `threejs-*` 13개 |
| 9 | OpenMontage | ⚠️ 프로젝트 통째로 써야 함 (스킬 폴더로 복사 불가) | 없음 |
| 10 | Awesome Claude Video Skills | ℹ️ 설치할 것 없음 (링크 모음) | 없음 |

## Mac에 모두 설치하기 (모든 프로젝트에서 쓰기)

맥북 터미널에서 순서대로 실행하세요. 모두 `~/.claude/skills/`에 설치됩니다.

### 0. 필요한 프로그램

```bash
brew install ffmpeg git node python@3.12
```

### 1. Ghost Editor

```bash
git clone https://github.com/kurbaitaev/ghost-editor ~/.claude/skills/ghost-editor
```

그 다음 Claude Code에서 "~/.claude/skills/ghost-editor/docs/INSTALL.md 따라서 설치 마무리해 줘"라고 말하세요.

### 2. Motion Skills

```bash
npx skills add iart-ai/motion-skills
```

### 3. FFmpeg Skill

```bash
npx ffmpeg-skill setup
```

자막 자동 생성까지 쓰려면:

```bash
pip3 install faster-whisper
```

### 4. MotionClone (선택, 대부분 Mac에서는 실행 불가)

클로드 스킬이 아니라 논문 코드입니다. CUDA GPU가 있는 PC에서 Stable Diffusion 1.5와 AnimateDiff 모델을 내려받아 파이썬으로 실행합니다. 자세한 방법은 github.com/LPengYang/MotionClone 의 README를 보세요.

### 5. REA Video

Claude Code에서 이렇게 말하세요.

```text
Install https://github.com/JuneYaooo/rea-video, then break down this video: /path/to/video.mp4
```

### 6. Claude YouTube

```bash
git clone https://github.com/agricidaniel/claude-youtube.git /tmp/claude-youtube
```

```bash
cp -r /tmp/claude-youtube/skills/claude-youtube ~/.claude/skills/claude-youtube
```

### 7. HyperFrames

```bash
npx skills add heygen-com/hyperframes
```

선택 화면에서 "Core Skills"를 고르세요.

### 8. Three.js Skills

```bash
npx skills add cloudai-x/threejs-skills
```

### 9. OpenMontage (선택)

스킬이 아니라 영상 제작 프로젝트 전체입니다. 쓰고 싶은 폴더에서 실행하고, 그 폴더를 Claude Code로 열어 작업합니다.

```bash
git clone https://github.com/openmontageinc/openmontage.git ~/OpenMontage
```

```bash
cd ~/OpenMontage && make setup
```

### 10. Awesome Claude Video Skills

설치할 것은 없습니다. 위 9개 말고 다른 스킬을 찾을 때 github.com/zhuyansen/awesome-claude-video-skills 목록을 보세요.

## 라이선스

복사한 스킬은 원래 레포의 라이선스를 따릅니다. Ghost Editor, Motion Skills, FFmpeg Skill, Claude YouTube, Three.js Skills는 MIT, REA Video와 HyperFrames는 Apache-2.0입니다. Ghost Editor는 용량을 줄이려고 문서 속 GIF와 JPG 이미지를 뺐습니다.
