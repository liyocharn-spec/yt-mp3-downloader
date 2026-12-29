$out = Join-Path (Get-Location).Path "mp3"
New-Item -ItemType Directory -Force -Path $out | Out-Null
Get-Content (Join-Path (Get-Location).Path "links.txt") | Where-Object { $_ -match "youtube|youtu.be" } | ForEach-Object {
    yt-dlp --no-playlist -x --audio-format mp3 --audio-quality 0 -o "$out\%(title)s.%(ext)s" $_.Trim()
}
Write-Host "Done: $out"
