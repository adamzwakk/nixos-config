URL=$(wl-paste)

# Simple check for http(s) URLs
if [[ "$URL" =~ ^https?:// ]]; then
    mpv --ytdl-format='bestvideo[height<=?1080][vcodec^=avc1]+bestaudio/bestvideo[height<=?1080]+bestaudio/best' "$URL"
else
    notify-send "mpv-clipboard" "No valid URL in clipboard"
fi