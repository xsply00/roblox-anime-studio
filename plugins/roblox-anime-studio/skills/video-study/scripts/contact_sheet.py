"""Sample local reference footage for a visual pass. Python 3 and FFmpeg on PATH."""
import argparse
import json
from pathlib import Path
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("video", type=Path)
parser.add_argument("output", type=Path)
parser.add_argument("--start", type=float, default=0.0)
parser.add_argument("--end", type=float)
parser.add_argument("--count", type=int, default=12)
parser.add_argument("--width", type=int, default=300)
args = parser.parse_args()
source = args.video.resolve(strict=True)
out = args.output.resolve()
if out.exists() or out.suffix.lower() not in {".jpg", ".png"}:
    parser.error("Choose an unused .jpg or .png output path")
if not 2 <= args.count <= 40 or not 128 <= args.width <= 640:
    parser.error("Choose 2–40 samples and width 128–640")
probe = subprocess.check_output(["ffprobe", "-v", "error", "-select_streams", "v:0",
    "-show_entries", "stream=width,height:format=duration", "-of", "json", str(source)])
metadata = json.loads(probe)
if not metadata.get("streams"):
    parser.error("No video track. Use audio review for this file")
duration = float(metadata["format"]["duration"])
end = duration if args.end is None else args.end
if not 0 <= args.start < end <= duration:
    parser.error("Invalid time window")
out.parent.mkdir(parents=True, exist_ok=True)
step = (end - args.start) / args.count
cols = min(args.count, 4)
rows = (args.count + cols - 1) // cols
filters = []
command = ["ffmpeg", "-hide_banner", "-loglevel", "error", "-n"]
times = []
for i in range(args.count):
    t = args.start + step * (i + 0.5)
    times.append(round(t, 3))
    command += ["-threads", "1", "-ss", f"{t:.6f}", "-i", str(source)]
    filters.append(f"[{i}:v:0]trim=end_frame=1,setpts=PTS-STARTPTS,scale={args.width}:-2,setsar=1[v{i}]")
labels = "".join(f"[v{i}]" for i in range(args.count))
filters.append(labels + f"concat=n={args.count}:v=1:a=0,tile={cols}x{rows}:nb_frames={args.count}:padding=3[sheet]")
command += ["-filter_complex_threads", "1", "-filter_complex", ";".join(filters),
    "-map", "[sheet]", "-frames:v", "1", "-q:v", "3", str(out)]
subprocess.run(command, check=True)
if not out.is_file() or out.stat().st_size == 0:
    parser.error("No sheet produced. Try ending earlier")
print(json.dumps({"duration": duration, "requested_seconds_row_major": times}))
