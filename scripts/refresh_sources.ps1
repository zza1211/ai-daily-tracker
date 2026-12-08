param(
  [string]$Date = (Get-Date -Format 'yyyy-MM-dd'),
  [string]$Topic = 'AI 训练 推理 Agent 记忆 自进化',
  [int]$Days = 2,
  [switch]$SkipResearch
)

$ErrorActionPreference = 'Stop'
$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$opmlPath = Join-Path $repoRoot 'sources\feeds.opml'
$runtimeRoot = Join-Path $env:LOCALAPPDATA 'ai-daily-tracker\source-runs'
$runDir = Join-Path $runtimeRoot $Date

New-Item -ItemType Directory -Force -Path $runDir | Out-Null

$pathEntries = @(
  (Join-Path $HOME '.local\bin'),
  (Join-Path $env:LOCALAPPDATA 'Programs\PrintingPress\bin')
)
$env:PATH = (($pathEntries + $env:PATH) -join ';')
$env:FROM_BROWSER = 'off'
$env:INCLUDE_SOURCES = 'juejin,v2ex'
$env:NEWS_RSS_USER_AGENT = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36'
$env:NEWS_RSS_ACCEPT_LANGUAGE = 'zh-CN,zh;q=0.9,en-US;q=0.8,en;q=0.7'

$domesticNoProxy = @(
  '.qbitai.com',
  '.infoq.cn',
  '.v2ex.com',
  '.zhihu.com',
  '.jiqizhixin.com',
  '.linux.do'
)
$existingNoProxy = @($env:NO_PROXY -split ',' | Where-Object { $_ })
$mergedNoProxy = @($existingNoProxy + $domesticNoProxy | Select-Object -Unique)
$env:NO_PROXY = $mergedNoProxy -join ','
$env:no_proxy = $env:NO_PROXY

$newsRss = Get-Command 'news-rss-pp-cli' -ErrorAction SilentlyContinue
if (-not $newsRss) {
  throw '找不到 news-rss-pp-cli。请先运行项目安装步骤，或把 Printing Press CLI 目录加入 PATH。'
}

$skillDir = $env:LAST30DAYS_SKILL_DIR
if (-not $skillDir) {
  $skillDir = Join-Path $HOME '.agents\skills\last30days'
}
$enginePath = Join-Path $skillDir 'scripts\last30days.py'
if (-not (Test-Path -LiteralPath $enginePath)) {
  throw "找不到 last30days 引擎：$enginePath。请设置 LAST30DAYS_SKILL_DIR。"
}

$pythonPath = $env:LAST30DAYS_PYTHON
if (-not $pythonPath) {
  $uv = Get-Command 'uv' -ErrorAction SilentlyContinue
  if ($uv) {
    $pythonPath = (& $uv.Source python find '>=3.12' | Select-Object -First 1).Trim()
  }
}
if (-not $pythonPath) {
  $pythonPath = (Get-Command 'python' -ErrorAction SilentlyContinue).Source
}
if (-not $pythonPath) {
  throw '找不到 Python 3.12+。请设置 LAST30DAYS_PYTHON。'
}

Write-Output "同步 RSS 订阅：$opmlPath"
& $newsRss.Source feeds import $opmlPath --pack daily-ai --agent --yes --no-input | Set-Content -LiteralPath (Join-Path $runDir 'rss-import.json') -Encoding UTF8
& $newsRss.Source sync --pack daily-ai --agent --no-input --skip-clusters | Set-Content -LiteralPath (Join-Path $runDir 'rss-sync.json') -Encoding UTF8
& $newsRss.Source audit --pack daily-ai --only-issues --agent --json --no-input | Set-Content -LiteralPath (Join-Path $runDir 'rss-audit.json') -Encoding UTF8

foreach ($query in @('AI', 'agent')) {
  $safeName = $query.ToLowerInvariant()
  & $newsRss.Source search $query --pack daily-ai --days 7 --limit 50 --agent --json --no-input | Set-Content -LiteralPath (Join-Path $runDir "rss-$safeName.json") -Encoding UTF8
}

$arxiv = Get-Command 'arxiv-pp-cli' -ErrorAction SilentlyContinue
if ($arxiv) {
  & $arxiv.Source query --search-query 'all:"agent"' --max-results 20 --sort-by submittedDate --sort-order descending --agent --no-input --yes | Set-Content -LiteralPath (Join-Path $runDir 'arxiv-agent.json') -Encoding UTF8
}

$techmeme = Get-Command 'techmeme-pp-cli' -ErrorAction SilentlyContinue
if ($techmeme) {
  & $techmeme.Source sync --agent --no-input --yes | Set-Content -LiteralPath (Join-Path $runDir 'techmeme-sync.json') -Encoding UTF8
  & $techmeme.Source since "$Days`d" --agent --json --no-input --yes | Set-Content -LiteralPath (Join-Path $runDir 'techmeme.json') -Encoding UTF8
}

if (-not $SkipResearch) {
  Write-Output "运行 last30days：$Topic"
  & $pythonPath $enginePath $Topic --research-only --emit=json --json-profile=agent --quick --days $Days --search 'reddit,hackernews,v2ex,juejin,digg,arxiv,techmeme,news_rss' --auto-resolve --no-browser-cookies --save-dir $runDir --output (Join-Path $runDir 'last30days.json')

  foreach ($source in @('juejin', 'v2ex')) {
    & $pythonPath $enginePath 'AI' --research-only --emit=json --json-profile=agent --quick --days 7 --search $source --auto-resolve --no-browser-cookies --save-dir $runDir --output (Join-Path $runDir "$source.json")
  }
}

Write-Output "来源运行记录：$runDir"
