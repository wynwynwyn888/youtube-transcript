#!/bin/bash
# YouTube Transcript Extraction Script
# Usage: ./get-transcript.sh "YOUTUBE_URL"

URL="$1"
OUTPUT_DIR="/tmp/yt-transcript"

if [ -z "$URL" ]; then
    echo "Usage: $0 \"YOUTUBE_URL\""
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

echo "Fetching transcript for: $URL"
echo ""

# Check available subtitles first
echo "=== Available captions ==="
yt-dlp --list-subs "$URL" 2>&1 | grep -E "^(en|zh|zh-Hant|zh-Hans|es|ja|ko)" | head -20

echo ""
echo "=== Downloading English transcript ==="
yt-dlp --write-auto-subs --sub-langs en --skip-download --write-srt --convert-subs srt "$URL" -o "$OUTPUT_DIR" 2>&1

TRANSCRIPT_FILE="$OUTPUT_DIR.en.srt"

if [ -f "$TRANSCRIPT_FILE" ]; then
    echo ""
    echo "=== Transcript saved to: $TRANSCRIPT_FILE ==="
    echo "Word count: $(wc -w < "$TRANSCRIPT_FILE")"
    echo ""
    echo "=== First 20 lines ==="
    head -20 "$TRANSCRIPT_FILE"
else
    echo ""
    echo "⚠️ No transcript found. Try --sub-langs en-orig or check if video has captions."
fi