#!/usr/bin/env bash
# 클로드 영상 편집 스킬 Top 10 을 맥북의 ~/.claude/skills 에 설치합니다.
# 이미 있는 스킬 폴더는 건드리지 않고 건너뜁니다.
#   다시 설치:  FORCE=1 bash install-video-skills-mac.sh
#   선택 설치:  WITH_OPENMONTAGE=1 bash install-video-skills-mac.sh   (~/OpenMontage 에 프로젝트 설치)
set -uo pipefail

SKILLS="$HOME/.claude/skills"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$SKILLS"

say()  { printf '\n\033[1;34m▶ %s\033[0m\n' "$*"; }
ok()   { printf '  \033[32m✓\033[0m %s\n' "$*"; }
warn() { printf '  \033[33m!\033[0m %s\n' "$*"; }
FAILED=()

# ---------------------------------------------------------------- 0. 필수 프로그램
say "0. 필수 프로그램 (Homebrew: ffmpeg, node, python, git, whisper)"
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew가 없습니다. https://brew.sh 의 설치 명령을 먼저 실행한 뒤 이 스크립트를 다시 실행하세요."
  exit 1
fi
for f in git ffmpeg node python@3.12 openai-whisper; do
  if brew list --formula "$f" >/dev/null 2>&1; then ok "$f 이미 있음"
  else brew install "$f" && ok "$f 설치" || { warn "$f 설치 실패"; FAILED+=("brew $f"); }
  fi
done

# 레포를 임시 폴더에 받고, 그 안의 스킬 폴더를 ~/.claude/skills 로 복사
clone() { git clone -q --depth 1 "https://github.com/$1.git" "$TMP/$(basename "$1")"; }
install_dir() { # $1 = 복사할 폴더, $2 = 스킬 이름
  local dest="$SKILLS/$2"
  if [ -e "$dest" ] && [ "${FORCE:-0}" != 1 ]; then ok "$2 이미 있음 (건너뜀)"; return; fi
  rm -rf "$dest" && cp -R "$1" "$dest" && ok "$2"
}
install_skills_of() { # $1 = owner/repo, 그 레포 skills/ 아래 폴더 전부
  if clone "$1"; then
    for d in "$TMP/$(basename "$1")"/skills/*/; do
      [ -f "$d/SKILL.md" ] && install_dir "$d" "$(basename "$d")"
    done
  else warn "$1 받기 실패"; FAILED+=("$1"); fi
}

# ---------------------------------------------------------------- 1. Ghost Editor
say "1. Ghost Editor"
if [ -e "$SKILLS/ghost-editor" ] && [ "${FORCE:-0}" != 1 ]; then ok "ghost-editor 이미 있음 (건너뜀)"
else
  rm -rf "$SKILLS/ghost-editor"
  if git clone -q https://github.com/kurbaitaev/ghost-editor "$SKILLS/ghost-editor"; then ok "ghost-editor"
  else warn "ghost-editor 받기 실패"; FAILED+=("ghost-editor"); fi
fi
if [ -d "$SKILLS/ghost-editor" ]; then
  PKGS="numpy opencv-python pillow"
  python3 -m pip install --user -q $PKGS 2>/dev/null \
    || python3 -m pip install --user -q --break-system-packages $PKGS \
    || { warn "파이썬 패키지 설치 실패: $PKGS"; FAILED+=("pip $PKGS"); }
  python3 "$SKILLS/ghost-editor/scripts/library_restore.py" || { warn "효과음·음악 받기 실패"; FAILED+=("ghost-editor library"); }
  bash "$SKILLS/ghost-editor/scripts/doctor.sh" || true
fi

# ---------------------------------------------------------------- 2. Motion Skills
say "2. Motion Skills"
install_skills_of iart-ai/motion-skills

# ---------------------------------------------------------------- 3. FFmpeg Skill
say "3. FFmpeg Skill"
if [ -e "$SKILLS/ffmpeg-skill" ] && [ "${FORCE:-0}" != 1 ]; then ok "ffmpeg-skill 이미 있음 (건너뜀)"
else npx -y ffmpeg-skill setup --no-ffmpeg || { warn "ffmpeg-skill 설치 실패"; FAILED+=("ffmpeg-skill"); }
fi

# ---------------------------------------------------------------- 4. MotionClone
say "4. MotionClone"
warn "스킬이 아닌 연구용 코드(NVIDIA GPU 필요)라 맥에는 설치하지 않습니다."

# ---------------------------------------------------------------- 5~8
say "5. REA Video";        install_skills_of JuneYaooo/rea-video
say "6. Claude YouTube";   install_skills_of agricidaniel/claude-youtube
say "7. HyperFrames";      install_skills_of heygen-com/hyperframes
say "8. Three.js Skills";  install_skills_of cloudai-x/threejs-skills

# ---------------------------------------------------------------- 9. OpenMontage (선택)
say "9. OpenMontage"
if [ "${WITH_OPENMONTAGE:-0}" = 1 ]; then
  if [ -d "$HOME/OpenMontage" ]; then ok "~/OpenMontage 이미 있음"
  elif git clone -q https://github.com/openmontageinc/openmontage.git "$HOME/OpenMontage"; then
    (cd "$HOME/OpenMontage" && make setup) && ok "~/OpenMontage" || { warn "OpenMontage make setup 실패"; FAILED+=("openmontage"); }
  else warn "OpenMontage 받기 실패"; FAILED+=("openmontage"); fi
else
  warn "건너뜀. 설치하려면: WITH_OPENMONTAGE=1 bash install-video-skills-mac.sh"
fi

say "10. Awesome Claude Video Skills"
ok "링크 모음이라 설치할 것 없음: github.com/zhuyansen/awesome-claude-video-skills"

# ---------------------------------------------------------------- 결과
say "결과"
echo "  설치된 스킬 폴더: $(find "$SKILLS" -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')개  ($SKILLS)"
if [ ${#FAILED[@]} -eq 0 ]; then ok "모두 끝났습니다. Claude Code를 새로 실행하면 스킬이 보입니다."
else warn "실패한 항목: ${FAILED[*]}"; echo "  이 화면을 Claude Code에 붙여넣고 고쳐 달라고 하세요."; fi
