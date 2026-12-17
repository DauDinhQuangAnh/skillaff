# Merge two Veo clips into one exact 15.0s video (each clip trimmed to 7.5s),
# or trim a single video to exactly 15.0s. Output: -OutFile, or the user's Downloads folder if omitted.
# Usage:
#   merge-clips.ps1 -ClipA a.mp4 -ClipB b.mp4 -Name ao-thun-gau
#   merge-clips.ps1 -Single extended.mp4 -Name ao-thun-gau
param(
    [string]$ClipA,
    [string]$ClipB,
    [string]$Single,
    [string]$Name = 'video',
    [double]$Total = 15.0,
    [string]$OutFile
)
$ErrorActionPreference = 'Stop'

if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
    Write-Host 'ERROR: ffmpeg not found.'
    Write-Host 'Install it (ask the user first):  winget install Gyan.FFmpeg'
    Write-Host 'Then open a new terminal and run this script again.'
    exit 2
}

function Test-Audio([string]$path) {
    $out = & ffprobe -v error -select_streams a -show_entries stream=index -of csv=p=0 "$path" 2>$null
    return [bool]$out
}

$downloads = Join-Path $env:USERPROFILE 'Downloads'
$stamp = Get-Date -Format 'yyyyMMdd-HHmm'
$safeName = ($Name -replace '[^a-zA-Z0-9\-_]', '-')
$outFile = if ($OutFile) { $OutFile } else { Join-Path $downloads "affiliate_$($safeName)_$stamp.mp4" }
$norm = 'scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,setsar=1,fps=30'

if ($Single) {
    if (-not (Test-Path $Single)) { Write-Error "File not found: $Single"; exit 1 }
    & ffmpeg -y -hide_banner -loglevel error -i "$Single" -t $Total -vf $norm -c:v libx264 -crf 18 -preset medium -c:a aac -b:a 192k "$outFile"
}
else {
    foreach ($c in @($ClipA, $ClipB)) {
        if (-not $c -or -not (Test-Path $c)) { Write-Error "Clip not found: $c"; exit 1 }
    }
    $half = [math]::Round($Total / 2, 3).ToString([Globalization.CultureInfo]::InvariantCulture)
    $hasAudio = (Test-Audio $ClipA) -and (Test-Audio $ClipB)
    if ($hasAudio) {
        $fc = "[0:v]trim=0:$half,setpts=PTS-STARTPTS,$norm[v0];[0:a]atrim=0:$half,asetpts=PTS-STARTPTS[a0];" +
              "[1:v]trim=0:$half,setpts=PTS-STARTPTS,$norm[v1];[1:a]atrim=0:$half,asetpts=PTS-STARTPTS[a1];" +
              "[v0][a0][v1][a1]concat=n=2:v=1:a=1[v][a]"
        & ffmpeg -y -hide_banner -loglevel error -i "$ClipA" -i "$ClipB" -filter_complex $fc -map '[v]' -map '[a]' -c:v libx264 -crf 18 -preset medium -c:a aac -b:a 192k "$outFile"
    }
    else {
        Write-Host 'WARNING: at least one clip has no audio track - merging video only.'
        $fc = "[0:v]trim=0:$half,setpts=PTS-STARTPTS,$norm[v0];[1:v]trim=0:$half,setpts=PTS-STARTPTS,$norm[v1];[v0][v1]concat=n=2:v=1:a=0[v]"
        & ffmpeg -y -hide_banner -loglevel error -i "$ClipA" -i "$ClipB" -filter_complex $fc -map '[v]' -c:v libx264 -crf 18 -preset medium "$outFile"
    }
}

if ($LASTEXITCODE -ne 0 -or -not (Test-Path $outFile)) { Write-Error 'ffmpeg failed.'; exit 1 }
$dur = & ffprobe -v error -show_entries format=duration -of csv=p=0 "$outFile"
Write-Host "OK: $outFile"
Write-Host "Duration: $dur s"
