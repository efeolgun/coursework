#!/bin/bash
# extract_frames.sh
# Usage: ./extract_frames.sh input_video.mp4 outdir
# Requires ffmpeg installed.
if [ "$#" -ne 2 ]; then
  echo "Usage: ./extract_frames.sh input_video.mp4 outdir"
  exit 1
fi
mkdir -p "$2"
# Extract at 1 fps; adjust fps (e.g., 2) if you want more frames
ffmpeg -i "$1" -vf fps=1 -q:v 2 "$2/frame_%04d.png"
echo "Frames saved to $2"
