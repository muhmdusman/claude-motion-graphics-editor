#!/usr/bin/env bash
# Checks the tools the pipeline needs. Exit 1 if a required tool is missing.
ok=0
check() { # name cmd required hint
  if command -v "$2" >/dev/null 2>&1; then printf "ok      %s (%s)\n" "$1" "$($2 ${5:---version} 2>&1 | head -1)"
  else printf "%-7s %s -> %s\n" "$([ "$3" = req ] && echo MISSING || echo missing)" "$1" "$4"; [ "$3" = req ] && ok=1; fi
}
check node node req "install Node 22+ (https://nodejs.org)"
check npm npm req "comes with Node"
check ffmpeg ffmpeg req "sudo apt install ffmpeg  |  brew install ffmpeg" -version
check ffprobe ffprobe req "ships with ffmpeg" -version
check python3 python3 opt "needed for video-use helpers"
check yt-dlp yt-dlp opt "optional, download online sources"
if command -v node >/dev/null; then
  major=$(node -p 'process.versions.node.split(".")[0]'); [ "$major" -ge 22 ] || { echo "MISSING Node 22+ (found $major)"; ok=1; }
  echo "--- hyperframes doctor"; npx --yes hyperframes doctor --json 2>/dev/null | head -40 || echo "run: npx hyperframes doctor"
fi
[ -f .env ] || echo "note: no .env (optional keys, see .env.example)"
exit $ok
