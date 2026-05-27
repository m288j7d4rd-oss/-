# commit_changes.ps1
# 用法：在仓库根目录 PowerShell 中运行：
#   .\commit_changes.ps1

function Check-Git {
    $git = Get-Command git -ErrorAction SilentlyContinue
    if (-not $git) {
        Write-Host "Git 未安装或未在 PATH 中。请先安装 Git 或在终端配置 PATH。" -ForegroundColor Yellow
        return $false
    }
    return $true
}

if (-not (Check-Git)) { exit 1 }

$branch = "ai/prompt-updates"

# 创建并切换分支
git rev-parse --is-inside-work-tree 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "当前目录不是一个 Git 仓库。请在仓库根目录运行此脚本。" -ForegroundColor Red
    exit 1
}

# 创建分支（若已存在则切换）
$existing = git branch --list $branch
if ($existing) {
    Write-Host "分支 $branch 已存在，切换到该分支..."
    git checkout $branch
} else {
    Write-Host "创建并切换到分支 $branch..."
    git checkout -b $branch
}

# 添加并提交修改的文件
git add .prompt.md .prompt.frontend.md .prompt.backend.md .agent.md 2>$null
git add -A

# 检查是否有要提交的更改
$changes = git status --porcelain
if (-not $changes) {
    Write-Host "没有检测到未提交的更改。" -ForegroundColor Yellow
    exit 0
}

git commit -m "chore: add structured agent/prompt templates and fix agent config"
if ($LASTEXITCODE -ne 0) {
    Write-Host "提交失败，请查看 Git 输出以获取详情。" -ForegroundColor Red
    exit 1
}

Write-Host "提交成功。你可以运行 'git push -u origin $branch' 将分支推送到远端。" -ForegroundColor Green
