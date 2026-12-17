# QC helper: prints duration/resolution and saves 12 evenly spaced frames as JPG (uses built-in Windows media APIs, no ffmpeg).
# Usage: check-video.ps1 -Video <file.mp4> [-OutDir <folder>] [-Count 12]
param([Parameter(Mandatory=$true)][string]$Video,[string]$OutDir,[int]$Count=12)
$In=(Resolve-Path $Video).Path
if(-not $OutDir){$OutDir=Join-Path (Split-Path -Parent $In) (([IO.Path]::GetFileNameWithoutExtension($In)) + '_frames')}
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$Prefix='frame'
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Runtime.WindowsRuntime
$asTask=([System.WindowsRuntimeSystemExtensions].GetMethods()|?{$_.Name -eq 'AsTask' -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1'})[0]
function Await($op,[Type]$t){$m=$asTask.MakeGenericMethod($t);$task=$m.Invoke($null,@($op));$task.Wait(-1)|Out-Null;$task.Result}
[Windows.Storage.StorageFile,Windows.Storage,ContentType=WindowsRuntime]|Out-Null
[Windows.Media.Editing.MediaComposition,Windows.Media.Editing,ContentType=WindowsRuntime]|Out-Null
[Windows.Media.Editing.MediaClip,Windows.Media.Editing,ContentType=WindowsRuntime]|Out-Null
$f=Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($In)) ([Windows.Storage.StorageFile])
$clip=Await ([Windows.Media.Editing.MediaClip]::CreateFromFileAsync($f)) ([Windows.Media.Editing.MediaClip])
$comp=New-Object Windows.Media.Editing.MediaComposition
[System.Collections.Generic.ICollection[Windows.Media.Editing.MediaClip]].GetMethod("Add").Invoke($comp.Clips,@($clip))|Out-Null
$dur=$clip.OriginalDuration.TotalSeconds
$p=$clip.GetVideoEncodingProperties()
"DURATION=$dur W=$($p.Width) H=$($p.Height) FPS=$($p.FrameRate.Numerator)/$($p.FrameRate.Denominator)"
$n=$Count
for($i=0;$i -lt $n;$i++){
  $t=[TimeSpan]::FromSeconds([math]::Min($dur-0.05, ($i+0.5)*$dur/$n))
  $s=Await ($comp.GetThumbnailAsync($t,270,480,[Windows.Media.Editing.VideoFramePrecision]::NearestFrame)) ([Windows.Graphics.Imaging.ImageStream])
  $st=[System.IO.WindowsRuntimeStreamExtensions]::AsStreamForRead($s)
  $out=Join-Path $OutDir ("{0}_{1:00}_{2:0.0}s.jpg" -f $Prefix,$i,$t.TotalSeconds)
  $fs=[IO.File]::Create($out);$st.CopyTo($fs);$fs.Close()
}
"FRAMES=$OutDir"
