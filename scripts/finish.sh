#!/usr/bin/env bash
# 烧字幕 + 响度统一到 -14 LUFS
# 用法：bash scripts/finish.sh 成片.mp4 台词.srt 输出.mp4 [字体名]
set -euo pipefail

if [ $# -lt 3 ]; then
  echo "用法：bash scripts/finish.sh 成片.mp4 台词.srt 输出.mp4 [字体名]" >&2
  exit 1
fi

abspath() { (cd "$(dirname "$1")" && printf '%s/%s\n' "$(pwd)" "$(basename "$1")"); }

IN="$(abspath "$1")"; SRT="$(abspath "$2")"; OUT="$(abspath "$3")"
FONT="${4:-Noto Sans CJK SC Black}"

[ -f "$IN" ] || { echo "找不到视频：$IN" >&2; exit 1; }
[ -f "$SRT" ] || { echo "找不到字幕：$SRT" >&2; exit 1; }

# 找一个带 libass（subtitles 滤镜）的 ffmpeg。Homebrew 默认的 ffmpeg 不带，ffmpeg-full 带
FFMPEG=""
for c in "${FFMPEG_BIN:-}" ffmpeg /opt/homebrew/opt/ffmpeg-full/bin/ffmpeg /usr/local/opt/ffmpeg-full/bin/ffmpeg; do
  [ -n "$c" ] || continue
  command -v "$c" >/dev/null 2>&1 || continue
  filters="$("$c" -hide_banner -filters 2>/dev/null || true)"
  case "$filters" in *" subtitles "*) FFMPEG="$c"; break ;; esac
done
if [ -z "$FFMPEG" ]; then
  echo "没找到带字幕功能（libass）的 ffmpeg。macOS 可以装：brew install ffmpeg-full；也可以用 FFMPEG_BIN=/路径/ffmpeg 指定。" >&2
  exit 1
fi

# 字幕滤镜对路径里的空格、冒号、中文敏感：复制到临时目录，用相对路径调用
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cp "$SRT" "$WORK/subs.srt"

(
  cd "$WORK"
  "$FFMPEG" -v error -y -i "$IN" \
    -vf "subtitles=subs.srt:force_style='FontName=${FONT},FontSize=13,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=1.2,Shadow=0,MarginV=70,Alignment=2'" \
    -c:v libx264 -crf 18 -preset medium \
    -af "loudnorm=I=-14:TP=-1.5:LRA=11" -c:a aac -b:a 192k \
    "$OUT"
)

echo "完成：$OUT"
