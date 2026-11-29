#!/usr/bin/env bash
# Usage: scripts/probe.sh <media file>   Prints facts and warnings about a footage file.
set -euo pipefail
f="${1:?usage: probe.sh <file>}"
command -v ffprobe >/dev/null || { echo "ffprobe missing (install ffmpeg)"; exit 1; }
j=$(ffprobe -v error -show_format -show_streams -of json "$f")
python3 - "$j" <<'PY'
import json,sys
d=json.loads(sys.argv[1]); v=next((s for s in d["streams"] if s["codec_type"]=="video"),None)
a=next((s for s in d["streams"] if s["codec_type"]=="audio"),None)
dur=float(d["format"].get("duration",0)); print(f"duration: {dur:.1f}s")
w=[]
if v:
    n,m=(v.get("r_frame_rate","0/1")+"/1").split("/")[:2]; fps=float(n)/float(m or 1)
    print(f"video: {v['width']}x{v['height']} @ {fps:.2f} fps, {v['codec_name']}")
    if min(v["width"],v["height"])<720: w.append("below 720p: will look soft when upscaled")
    if v.get("tags",{}).get("rotate") or any(s.get("rotation") for s in v.get("side_data_list",[])): w.append("rotation metadata present: verify orientation")
else: w.append("no video stream")
if a: print(f"audio: {a['codec_name']} {a.get('channels')}ch {a.get('sample_rate')} Hz")
else: w.append("no audio stream")
for x in w: print("WARN:",x)
PY
if ffmpeg -hide_banner -i "$f" -af ebur128=peak=true -f null - 2>&1 | grep -A12 "Summary" | grep -E "I:|Peak:"; then :; fi
