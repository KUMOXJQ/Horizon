# Daily Horizon run for the local Windows installation.
# Used by the Windows Task Scheduler task "Horizon Daily" at 08:00.
$ErrorActionPreference = 'Continue'
Set-Location 'E:\Horizon'

New-Item -ItemType Directory -Force -Path 'E:\Horizon\logs' | Out-Null
$stamp = Get-Date -Format 'yyyy-MM-dd'
$log = "E:\Horizon\logs\daily-$stamp.log"
$env:UV_CACHE_DIR = 'E:\uv-cache'

"==== Horizon daily run $stamp $(Get-Date -Format 'HH:mm:ss') ====" | Out-File -Append -Encoding utf8 $log

& 'E:\Horizon\.venv\Scripts\horizon.exe' --hours 24 *>> $log
if ($LASTEXITCODE -ne 0) {
    "horizon exited with $LASTEXITCODE" | Out-File -Append -Encoding utf8 $log
    exit $LASTEXITCODE
}

$bash = 'C:\Program Files\Git\bin\bash.exe'
& $bash -lc 'cd /e/Horizon && bash scripts/pages-language-index.sh' *>> $log

git add -f docs/_posts docs/lang-index *>> $log
git commit -m "Daily digest $stamp" -m "Co-Authored-By: Claude Code <noreply@anthropic.com>" *>> $log
if ($LASTEXITCODE -eq 0) {
    git push origin HEAD:main *>> $log
}

"==== finished $(Get-Date -Format 'HH:mm:ss') ====" | Out-File -Append -Encoding utf8 $log
exit 0
