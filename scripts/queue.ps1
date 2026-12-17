# Queue manager for affiliate-video-studio. All output is JSON (UTF-8).
# Actions:
#   status                                   -> config + counts (error NO_CONFIG on first run)
#   init -Todo <dir> -Done <dir> -ErrorDir <dir> [-Downloads <dir>] [-MaxPerRun N]
#                                            -> create the 3 folders + write config.json
#   list                                     -> pending product folders (oldest first)
#   collect -Folder <P> [-Since <yyyy-MM-ddTHH:mm:ss>] [-Name video.mp4] [-TimeoutSec 180]
#                                            -> wait for the newest .mp4 in Downloads, move it to <P>\<Name>
#   done -Folder <P>                         -> validate video + caption, move <P> to done_dir
#   fail -Folder <P> -Reason "<text>"        -> write loi.txt, move <P> to error_dir
param(
    [Parameter(Mandatory = $true)][ValidateSet('status', 'init', 'list', 'collect', 'done', 'fail')][string]$Action,
    [string]$Todo, [string]$Done, [string]$ErrorDir, [string]$Downloads, [int]$MaxPerRun = 0,
    [string]$Folder, [string]$Since, [string]$Name = 'video.mp4', [string]$Reason, [int]$TimeoutSec = 180,
    [string]$Config
)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$skillDir = Split-Path -Parent $PSScriptRoot
if (-not $Config) { $Config = Join-Path $skillDir 'config.json' }
$imgExt = @('.jpg', '.jpeg', '.png', '.webp')

function Out-Json($o) { $o | ConvertTo-Json -Depth 6 }
function Fail-Out($code, $msg, [int]$exit = 1) { Out-Json ([ordered]@{ ok = $false; error = $code; message = $msg }); exit $exit }

function Get-Cfg {
    if (-not (Test-Path -LiteralPath $Config)) {
        Fail-Out 'NO_CONFIG' 'Chua co config.json. Hoi nguoi dung 3 duong dan (cho-lam, da-lam, loi) roi chay -Action init.' 3
    }
    Get-Content -LiteralPath $Config -Raw -Encoding UTF8 | ConvertFrom-Json
}

function Get-DownloadsDir($cfg) {
    if ($cfg.downloads_dir) { return $cfg.downloads_dir }
    return (Join-Path $env:USERPROFILE 'Downloads')
}

function Get-Product($dir) {
    $linkFile = Join-Path $dir.FullName 'link.txt'
    $link = $null; $notes = ''
    if (Test-Path -LiteralPath $linkFile) {
        $lines = @(Get-Content -LiteralPath $linkFile -Encoding UTF8 | Where-Object { $_.Trim() -ne '' })
        # link = first line that looks like a URL; every other non-empty line is a note
        $urlLine = $lines | Where-Object { $_.Trim() -match '^https?://' } | Select-Object -First 1
        if ($urlLine) { $link = $urlLine.Trim() }
        $notes = (@($lines | Where-Object { $_ -ne $urlLine } | ForEach-Object { $_.Trim() }) -join "`n")
    }
    $imgs = @(Get-ChildItem -LiteralPath $dir.FullName -File |
            Where-Object { $imgExt -contains $_.Extension.ToLower() } |
            Sort-Object Name | ForEach-Object { $_.FullName })
    $missing = @()
    if ($imgs.Count -eq 0) { $missing += 'images' }
    if (-not $link) { $missing += 'link' }
    $state = 'new'
    if (Test-Path -LiteralPath (Join-Path $dir.FullName 'prompt.txt')) { $state = 'has_prompt' }
    if (@(Get-ChildItem -LiteralPath $dir.FullName -File -Filter *.mp4).Count -gt 0) { $state = 'has_video' }
    [ordered]@{
        name    = $dir.Name
        folder  = $dir.FullName
        link    = $link
        notes   = $notes
        images  = $imgs
        missing = $missing
        ready   = ($imgs.Count -gt 0)
        state   = $state
    }
}

function Move-Unique($src, $destRoot) {
    $leaf = Split-Path -Leaf $src
    $dest = Join-Path $destRoot $leaf
    if (Test-Path -LiteralPath $dest) { $dest = Join-Path $destRoot ('{0}_{1}' -f $leaf, (Get-Date -Format 'yyyyMMdd-HHmmss')) }
    Move-Item -LiteralPath $src -Destination $dest
    return $dest
}

function Require-Folder {
    if (-not $Folder -or -not (Test-Path -LiteralPath $Folder -PathType Container)) { Fail-Out 'BAD_FOLDER' "Khong tim thay thu muc: $Folder" }
    return (Resolve-Path -LiteralPath $Folder).Path
}

switch ($Action) {
    'init' {
        if (-not $Todo -or -not $Done -or -not $ErrorDir) { Fail-Out 'MISSING_ARGS' 'Can -Todo, -Done va -ErrorDir.' }
        foreach ($d in @($Todo, $Done, $ErrorDir)) { New-Item -ItemType Directory -Force -Path $d | Out-Null }
        if (-not $Downloads) { $Downloads = Join-Path $env:USERPROFILE 'Downloads' }
        $cfg = [ordered]@{
            todo_dir         = (Resolve-Path -LiteralPath $Todo).Path
            done_dir         = (Resolve-Path -LiteralPath $Done).Path
            error_dir        = (Resolve-Path -LiteralPath $ErrorDir).Path
            downloads_dir    = $Downloads
            max_per_run      = $MaxPerRun
            required_hashtag = '#TTSECampus'
            max_hashtags     = 5
        }
        $cfg | ConvertTo-Json | Set-Content -LiteralPath $Config -Encoding UTF8
        $guide = @'
CÁCH THÊM SẢN PHẨM
==================
Mỗi sản phẩm = 1 thư mục con trong thư mục này, đặt tên không dấu. Ví dụ: ao-thun-gau, khan-giay-top-gia

Trong thư mục con:
  - link.txt   : dòng 1 = link sản phẩm; các dòng sau (không bắt buộc) = ghi chú: màu, size, điểm muốn khoe, "Loai: thoi trang" / "Loai: gia dung" / "Loai: my pham"
  - ảnh sản phẩm: .jpg / .jpeg / .png / .webp (1 ảnh trở lên, ảnh rõ nhất đặt tên 1.jpg)

Thư mục bắt đầu bằng dấu _ sẽ bị bỏ qua (dùng để để nháp).
Xong thì nhắn Antigravity: "chạy skill làm video".
'@
        Set-Content -LiteralPath (Join-Path $cfg.todo_dir '_HUONG-DAN.txt') -Value $guide -Encoding UTF8
        Out-Json ([ordered]@{ ok = $true; config_file = $Config; config = $cfg })
    }
    'status' {
        $cfg = Get-Cfg
        $count = { param($p) if (Test-Path -LiteralPath $p) { @(Get-ChildItem -LiteralPath $p -Directory | Where-Object { $_.Name -notlike '_*' }).Count } else { -1 } }
        Out-Json ([ordered]@{
                ok = $true; config_file = $Config; config = $cfg
                pending = (& $count $cfg.todo_dir); done = (& $count $cfg.done_dir); failed = (& $count $cfg.error_dir)
            })
    }
    'list' {
        $cfg = Get-Cfg
        if (-not (Test-Path -LiteralPath $cfg.todo_dir)) { Fail-Out 'TODO_MISSING' "Khong thay thu muc cho-lam: $($cfg.todo_dir)" }
        $items = @(Get-ChildItem -LiteralPath $cfg.todo_dir -Directory |
                Where-Object { $_.Name -notlike '_*' -and $_.Name -notlike '.*' } |
                Sort-Object CreationTime, Name | ForEach-Object { Get-Product $_ })
        Out-Json ([ordered]@{ ok = $true; max_per_run = $cfg.max_per_run; count = $items.Count; items = $items })
    }
    'collect' {
        $cfg = Get-Cfg
        $P = Require-Folder
        $dl = Get-DownloadsDir $cfg
        if ($Since) { $sinceDt = [datetime]::Parse($Since) } else { $sinceDt = (Get-Date).AddMinutes(-15) }
        $deadline = (Get-Date).AddSeconds($TimeoutSec)
        $found = $null
        while ((Get-Date) -lt $deadline) {
            $recent = { param($f) ($f.LastWriteTime -ge $sinceDt) -or ($f.CreationTime -ge $sinceDt) }
            $partial = @(Get-ChildItem -LiteralPath $dl -File | Where-Object { @('.crdownload', '.part', '.tmp') -contains $_.Extension.ToLower() -and (& $recent $_) })
            $cand = Get-ChildItem -LiteralPath $dl -File -Filter *.mp4 | Where-Object { & $recent $_ } |
                Sort-Object LastWriteTime -Descending | Select-Object -First 1
            if ($cand -and $partial.Count -eq 0) {
                $s1 = $cand.Length; Start-Sleep -Seconds 2; $cand.Refresh()
                if ($cand.Length -gt 0 -and $cand.Length -eq $s1) { $found = $cand; break }
            }
            Start-Sleep -Seconds 2
        }
        if (-not $found) { Fail-Out 'NO_DOWNLOAD' "Khong thay file .mp4 moi trong $dl sau $TimeoutSec giay." 5 }
        $dest = Join-Path $P $Name
        if (Test-Path -LiteralPath $dest) { $dest = Join-Path $P ('{0}_{1}{2}' -f [IO.Path]::GetFileNameWithoutExtension($Name), (Get-Date -Format 'HHmmss'), [IO.Path]::GetExtension($Name)) }
        Move-Item -LiteralPath $found.FullName -Destination $dest
        Out-Json ([ordered]@{ ok = $true; from = $found.FullName; video = $dest; bytes = (Get-Item -LiteralPath $dest).Length })
    }
    'done' {
        $cfg = Get-Cfg
        $P = Require-Folder
        $problems = @()
        if (-not (Test-Path -LiteralPath (Join-Path $P 'video.mp4'))) { $problems += 'Thieu video.mp4' }
        $capFile = Join-Path $P 'caption.txt'
        if (-not (Test-Path -LiteralPath $capFile)) { $problems += 'Thieu caption.txt' }
        else {
            $cap = Get-Content -LiteralPath $capFile -Raw -Encoding UTF8
            $tags = @([regex]::Matches($cap, '#[\p{L}\p{N}_]+') | ForEach-Object { $_.Value })
            if ($tags.Count -gt [int]$cfg.max_hashtags) { $problems += "Caption co $($tags.Count) hashtag (toi da $($cfg.max_hashtags))" }
            if (-not ($tags | Where-Object { $_ -ieq $cfg.required_hashtag })) { $problems += "Caption thieu $($cfg.required_hashtag)" }
            if (@($tags | Select-Object -Unique).Count -ne $tags.Count) { $problems += 'Caption co hashtag trung lap' }
        }
        if ($problems.Count -gt 0) { Out-Json ([ordered]@{ ok = $false; error = 'NOT_READY'; problems = $problems }); exit 4 }
        $dest = Move-Unique $P $cfg.done_dir
        Out-Json ([ordered]@{ ok = $true; moved_to = $dest })
    }
    'fail' {
        $cfg = Get-Cfg
        $P = Require-Folder
        if (-not $Reason) { $Reason = '(khong ghi ly do)' }
        $txt = "Thoi gian: $(Get-Date -Format 'yyyy-MM-dd HH:mm')`r`nLy do: $Reason`r`n`r`nSua xong thi chuyen thu muc nay ve lai thu muc cho-lam de chay lai."
        Add-Content -LiteralPath (Join-Path $P 'loi.txt') -Value $txt -Encoding UTF8
        $dest = Move-Unique $P $cfg.error_dir
        Out-Json ([ordered]@{ ok = $true; moved_to = $dest; reason = $Reason })
    }
}
