# 批次下載 YouTube MP3

用 yt-dlp 直接抓，不用 y2mate 那種廣告網站。

## 安裝（一次）
開 PowerShell：
winget install yt-dlp.yt-dlp Gyan.FFmpeg
裝完重開 PowerShell。

## 使用
1. 下載本 repo（Code → Download ZIP）解壓
2. links.txt 貼上 YouTube 連結，一行一個（歌單連結一行可抓整份）
3. 在資料夾右鍵「在終端機中開啟」，執行：
powershell -ExecutionPolicy Bypass -File .\yt-mp3.ps1
4. mp3 在 mp3 子資料夾

注意：連結帶電台清單（list=RD...）時只抓單首。
