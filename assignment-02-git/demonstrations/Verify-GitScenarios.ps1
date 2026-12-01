$ErrorActionPreference = 'Stop'

$script:Root = Join-Path $PSScriptRoot ('.git-scenarios-' + [guid]::NewGuid().ToString('N'))
$script:Results = New-Object System.Collections.Generic.List[object]
$script:Utf8NoBom = New-Object System.Text.UTF8Encoding -ArgumentList $false

function Write-TestFile {
    param([string]$Path, [string]$Content)
    [System.IO.File]::WriteAllText($Path, $Content, $script:Utf8NoBom)
}

function Invoke-Git {
    param([string]$Repository, [string[]]$Arguments)
    $previousPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $output = & git -C $Repository @Arguments 2>&1
        $exitCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previousPreference
    }
    if ($exitCode -ne 0) {
        throw "git -C `"$Repository`" $($Arguments -join ' ') failed ($exitCode): $($output -join [Environment]::NewLine)"
    }
    return $output
}

function Invoke-GitExpectedFailure {
    param([string]$Repository, [string[]]$Arguments)
    $previousPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $output = & git -C $Repository @Arguments 2>&1
        $exitCode = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previousPreference
    }
    if ($exitCode -eq 0) {
        throw "Expected git -C `"$Repository`" $($Arguments -join ' ') to fail, but it succeeded."
    }
    return $output
}

function New-TestRepository {
    param([string]$Path)
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
    [void](Invoke-Git $Path @('init', '-b', 'main'))
    [void](Invoke-Git $Path @('config', 'user.name', 'HCL Scenario Test'))
    [void](Invoke-Git $Path @('config', 'user.email', 'hcl-scenario@example.invalid'))
    [void](Invoke-Git $Path @('config', 'core.autocrlf', 'false'))
    [void](Invoke-Git $Path @('config', 'core.editor', 'true'))
}

function New-BareRepository {
    param([string]$Path)
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
    [void](Invoke-Git $Path @('init', '--bare', '-b', 'main'))
}

function Assert-True {
    param([bool]$Condition, [string]$Message)
    if (-not $Condition) {
        throw $Message
    }
}

function Assert-Equal {
    param([string]$Expected, [string]$Actual, [string]$Message)
    if ($Expected -cne $Actual) {
        throw "$Message Expected <$Expected>; got <$Actual>."
    }
}

function Invoke-Scenario {
    param([int]$Number, [string]$Title, [scriptblock]$Action)
    try {
        & $Action
        $script:Results.Add([pscustomobject]@{ Question = ('Q{0:D2}' -f $Number); Status = 'PASS'; Detail = $Title })
        Write-Host ('PASS Q{0:D2}: {1}' -f $Number, $Title) -ForegroundColor Green
    } catch {
        $script:Results.Add([pscustomobject]@{ Question = ('Q{0:D2}' -f $Number); Status = 'FAIL'; Detail = $_.Exception.Message })
        Write-Host ('FAIL Q{0:D2}: {1}' -f $Number, $_.Exception.Message) -ForegroundColor Red
    }
}

try {
    New-Item -ItemType Directory -Path $script:Root -Force | Out-Null

    Invoke-Scenario 1 'Initialize main and show untracked billing files' {
        $repo = Join-Path $script:Root 'q01'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'billing.c') 'int main(void) { return 0; }'
        Write-TestFile (Join-Path $repo 'utils.c') 'void helper(void) {}'
        Write-TestFile (Join-Path $repo 'README.md') 'Billing app'
        $status = (Invoke-Git $repo @('status', '--short')) -join "`n"
        Assert-Equal 'main' ((Invoke-Git $repo @('branch', '--show-current')) -join '') 'Initial branch mismatch.'
        Assert-True ($status.Contains('billing.c') -and $status.Contains('utils.c') -and $status.Contains('README.md')) 'Expected files were not untracked.'
    }

    Invoke-Scenario 2 'Set repository-local identity and make first commit' {
        $repo = Join-Path $script:Root 'q02'
        New-TestRepository $repo
        [void](Invoke-Git $repo @('config', 'user.name', 'Arjun Kumar'))
        [void](Invoke-Git $repo @('config', 'user.email', 'arjun@example.com'))
        Write-TestFile (Join-Path $repo 'index.html') '<h1>Home</h1>'
        Write-TestFile (Join-Path $repo 'style.css') 'body {}'
        [void](Invoke-Git $repo @('add', 'index.html', 'style.css'))
        [void](Invoke-Git $repo @('commit', '-m', 'Add initial landing page'))
        $metadata = (Invoke-Git $repo @('show', '-s', '--format=%an <%ae> %s')) -join ''
        Assert-Equal 'Arjun Kumar <arjun@example.com> Add initial landing page' $metadata 'Commit metadata mismatch.'
        $files = (Invoke-Git $repo @('diff-tree', '--root', '--no-commit-id', '--name-only', '-r', 'HEAD') | Sort-Object) -join ','
        Assert-Equal 'index.html,style.css' $files 'First commit file list mismatch.'
    }

    Invoke-Scenario 3 'Stage selected files only and leave notes unstaged' {
        $repo = Join-Path $script:Root 'q03'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'attendance.py') 'print("old")'
        Write-TestFile (Join-Path $repo 'notes.txt') 'old notes'
        [void](Invoke-Git $repo @('add', '.'))
        [void](Invoke-Git $repo @('commit', '-m', 'Initial files'))
        Write-TestFile (Join-Path $repo 'attendance.py') 'print("attendance")'
        Write-TestFile (Join-Path $repo 'report.py') 'print("report")'
        Write-TestFile (Join-Path $repo 'notes.txt') 'new rough notes'
        [void](Invoke-Git $repo @('add', 'attendance.py', 'report.py'))
        [void](Invoke-Git $repo @('commit', '-m', 'Add attendance report'))
        $changed = (Invoke-Git $repo @('diff-tree', '--no-commit-id', '--name-only', '-r', 'HEAD')) -join "`n"
        $status = (Invoke-Git $repo @('status', '--short')) -join "`n"
        Assert-True ($changed.Contains('attendance.py') -and $changed.Contains('report.py') -and -not $changed.Contains('notes.txt')) 'Commit did not contain exactly the selected work.'
        Assert-True ($status.Contains('notes.txt')) 'Unstaged notes.txt edit was not preserved.'
    }

    Invoke-Scenario 4 'Clone a local repository into a custom folder and inspect history' {
        $origin = Join-Path $script:Root 'q04-origin.git'
        $seed = Join-Path $script:Root 'q04-seed'
        $cloneParent = Join-Path $script:Root 'q04-clones'
        $clone = Join-Path $cloneParent 'inventory'
        New-BareRepository $origin
        New-TestRepository $seed
        Write-TestFile (Join-Path $seed 'inventory.txt') 'stock'
        [void](Invoke-Git $seed @('add', 'inventory.txt'))
        [void](Invoke-Git $seed @('commit', '-m', 'Initial inventory'))
        [void](Invoke-Git $seed @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $seed @('push', '-u', 'origin', 'main'))
        New-Item -ItemType Directory -Path $cloneParent | Out-Null
        [void](Invoke-Git $cloneParent @('clone', $origin, 'inventory'))
        $log = (Invoke-Git $clone @('log', '--oneline')) -join "`n"
        Assert-True ($log.Contains('Initial inventory')) 'Cloned history is missing.'
        Assert-Equal $origin ((Invoke-Git $clone @('remote', 'get-url', 'origin')) -join '') 'Clone remote URL mismatch.'
    }

    Invoke-Scenario 5 'Push local main to bare origin and set upstream' {
        $origin = Join-Path $script:Root 'q05-origin.git'
        $repo = Join-Path $script:Root 'q05'
        New-BareRepository $origin
        New-TestRepository $repo
        1..3 | ForEach-Object {
            Write-TestFile (Join-Path $repo ("file$_.txt")) "content $_"
            [void](Invoke-Git $repo @('add', ("file$_.txt")))
            [void](Invoke-Git $repo @('commit', '-m', "Commit $_"))
        }
        [void](Invoke-Git $repo @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $repo @('push', '-u', 'origin', 'main'))
        $upstream = (Invoke-Git $repo @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{u}')) -join ''
        Assert-Equal 'origin/main' $upstream 'Upstream was not configured.'
        $remotes = (Invoke-Git $repo @('remote', '-v')) -join "`n"
        Assert-True ($remotes.Contains("origin`t$origin (fetch)") -and $remotes.Contains("origin`t$origin (push)")) 'Fetch/push remote listing mismatch.'
    }

    Invoke-Scenario 6 'Fetch, inspect, merge teammate commit, and resolve rejected push' {
        $origin = Join-Path $script:Root 'q06-origin.git'
        $seed = Join-Path $script:Root 'q06-seed'
        $sneha = Join-Path $script:Root 'q06-sneha'
        $teammate = Join-Path $script:Root 'q06-teammate'
        New-BareRepository $origin
        New-TestRepository $seed
        Write-TestFile (Join-Path $seed 'payroll.txt') 'base'
        [void](Invoke-Git $seed @('add', 'payroll.txt'))
        [void](Invoke-Git $seed @('commit', '-m', 'Initial payroll'))
        [void](Invoke-Git $seed @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $seed @('push', '-u', 'origin', 'main'))
        $parent = $script:Root
        [void](Invoke-Git $parent @('clone', $origin, 'q06-sneha'))
        [void](Invoke-Git $parent @('clone', $origin, 'q06-teammate'))
        [void](Invoke-Git $sneha @('config', 'user.name', 'Sneha'))
        [void](Invoke-Git $sneha @('config', 'user.email', 'sneha@example.invalid'))
        [void](Invoke-Git $teammate @('config', 'user.name', 'Teammate'))
        [void](Invoke-Git $teammate @('config', 'user.email', 'teammate@example.invalid'))
        Write-TestFile (Join-Path $sneha 'sneha.txt') 'Sneha work'
        [void](Invoke-Git $sneha @('add', 'sneha.txt'))
        [void](Invoke-Git $sneha @('commit', '-m', 'Sneha payroll change'))
        Write-TestFile (Join-Path $teammate 'teammate.txt') 'Teammate work'
        [void](Invoke-Git $teammate @('add', 'teammate.txt'))
        [void](Invoke-Git $teammate @('commit', '-m', 'Teammate payroll change'))
        [void](Invoke-Git $teammate @('push', 'origin', 'main'))
        $rejection = Invoke-GitExpectedFailure $sneha @('push', 'origin', 'main')
        [void](Invoke-Git $sneha @('fetch', 'origin'))
        $remoteOnly = (Invoke-Git $sneha @('log', '--oneline', 'main..origin/main')) -join "`n"
        Assert-True ($remoteOnly.Contains('Teammate payroll change')) 'Remote-only commit was not reviewable.'
        [void](Invoke-Git $sneha @('merge', 'origin/main'))
        [void](Invoke-Git $sneha @('push', 'origin', 'main'))
        Assert-True ($rejection -join "`n" -match 'rejected|fetch first|non-fast-forward') 'Expected push rejection was not reported.'
        Assert-True (Test-Path -LiteralPath (Join-Path $sneha 'teammate.txt')) 'Teammate change missing after merge.'
    }

    Invoke-Scenario 7 'Verify ignore rules, audit exception, and selected commit' {
        $repo = Join-Path $script:Root 'q07'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo '.gitignore') "config.env`nbuild/`n*.log`n!audit.log`n"
        Write-TestFile (Join-Path $repo 'main.c') 'int main(void) { return 0; }'
        Write-TestFile (Join-Path $repo 'utils.c') 'void helper(void) {}'
        Write-TestFile (Join-Path $repo 'config.env') 'PASSWORD=not-a-real-secret'
        Write-TestFile (Join-Path $repo 'debug.log') 'debug'
        Write-TestFile (Join-Path $repo 'error.log') 'error'
        Write-TestFile (Join-Path $repo 'audit.log') 'audit'
        New-Item -ItemType Directory -Path (Join-Path $repo 'build') | Out-Null
        Write-TestFile (Join-Path $repo 'build\output.o') 'binary placeholder'
        $status = (Invoke-Git $repo @('status', '--short')) -join "`n"
        Assert-True ($status.Contains('.gitignore') -and $status.Contains('main.c') -and $status.Contains('utils.c') -and $status.Contains('audit.log')) 'Expected trackable files are missing.'
        Assert-True (-not $status.Contains('config.env') -and -not $status.Contains('debug.log') -and -not $status.Contains('error.log') -and -not $status.Contains('build')) 'Ignored paths appeared in status.'
        [void](Invoke-Git $repo @('add', '.gitignore', 'main.c', 'utils.c', 'audit.log'))
        [void](Invoke-Git $repo @('commit', '-m', 'Add source files and gitignore'))
        $tracked = (Invoke-Git $repo @('ls-files')) -join "`n"
        Assert-True ($tracked.Contains('audit.log') -and -not $tracked.Contains('config.env')) 'Tracked path list does not honor the exception/ignore rules.'
    }

    Invoke-Scenario 8 'Untrack ignored password file without deleting local copy' {
        $origin = Join-Path $script:Root 'q08-origin.git'
        $repo = Join-Path $script:Root 'q08'
        New-BareRepository $origin
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'config.env') 'PASSWORD=not-a-real-secret'
        [void](Invoke-Git $repo @('add', 'config.env'))
        [void](Invoke-Git $repo @('commit', '-m', 'Add local config'))
        Write-TestFile (Join-Path $repo '.gitignore') 'config.env'
        [void](Invoke-Git $repo @('add', '.gitignore'))
        [void](Invoke-Git $repo @('commit', '-m', 'Ignore config'))
        [void](Invoke-Git $repo @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $repo @('push', '-u', 'origin', 'main'))
        [void](Invoke-Git $repo @('rm', '--cached', 'config.env'))
        [void](Invoke-Git $repo @('commit', '-m', 'Stop tracking config.env'))
        [void](Invoke-Git $repo @('push', 'origin', 'main'))
        Assert-True (Test-Path -LiteralPath (Join-Path $repo 'config.env')) 'Local ignored file was deleted.'
        Assert-True (-not ((Invoke-Git $repo @('ls-files')) -join "`n").Contains('config.env')) 'config.env is still tracked.'
    }

    Invoke-Scenario 9 'Verify SSH remote URL configuration only; do not authenticate' {
        $repo = Join-Path $script:Root 'q09'
        New-TestRepository $repo
        [void](Invoke-Git $repo @('remote', 'add', 'origin', 'https://github.com/rahul/payroll.git'))
        [void](Invoke-Git $repo @('remote', 'set-url', 'origin', 'git@github.com:rahul/payroll.git'))
        Assert-Equal 'git@github.com:rahul/payroll.git' ((Invoke-Git $repo @('remote', 'get-url', 'origin')) -join '') 'SSH-form remote URL mismatch.'
        Write-Host 'NOTE Q09: SSH key generation, key registration, and GitHub SSH authentication are intentionally not run.'
    }

    Invoke-Scenario 10 'Amend unpublished commit with login.css and corrected message' {
        $repo = Join-Path $script:Root 'q10'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'database.txt') 'database'
        [void](Invoke-Git $repo @('add', 'database.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'Add database connection'))
        Write-TestFile (Join-Path $repo 'login.html') '<h1>Login</h1>'
        [void](Invoke-Git $repo @('add', 'login.html'))
        [void](Invoke-Git $repo @('commit', '-m', 'Add loginn page'))
        Write-TestFile (Join-Path $repo 'login.css') 'h1 {}'
        [void](Invoke-Git $repo @('add', 'login.css'))
        [void](Invoke-Git $repo @('commit', '--amend', '-m', 'Add login page'))
        Assert-Equal '2' ((Invoke-Git $repo @('rev-list', '--count', 'HEAD')) -join '') 'Amend changed the expected history length.'
        Assert-Equal 'Add login page' ((Invoke-Git $repo @('show', '-s', '--format=%s', 'HEAD')) -join '') 'Amended message mismatch.'
        Assert-True ((Invoke-Git $repo @('show', '--format=', '--name-only', 'HEAD')) -join "`n" -match 'login.css') 'Amended commit is missing login.css.'
    }

    Invoke-Scenario 11 'Create and switch to feature/search' {
        $repo = Join-Path $script:Root 'q11'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'README.md') 'shopping app'
        [void](Invoke-Git $repo @('add', 'README.md'))
        [void](Invoke-Git $repo @('commit', '-m', 'Initial'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/search'))
        Assert-Equal 'feature/search' ((Invoke-Git $repo @('branch', '--show-current')) -join '') 'Wrong current branch.'
        Assert-True (((Invoke-Git $repo @('branch', '--list')) -join "`n").Contains('main')) 'main branch missing.'
    }

    Invoke-Scenario 12 'Rename login branch and safely delete merged signup locally/remotely' {
        $origin = Join-Path $script:Root 'q12-origin.git'
        $repo = Join-Path $script:Root 'q12'
        New-BareRepository $origin
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'README.md') 'base'
        [void](Invoke-Git $repo @('add', 'README.md'))
        [void](Invoke-Git $repo @('commit', '-m', 'Initial'))
        [void](Invoke-Git $repo @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $repo @('push', '-u', 'origin', 'main'))
        [void](Invoke-Git $repo @('switch', '-c', 'featur/login'))
        Write-TestFile (Join-Path $repo 'login.txt') 'login'
        [void](Invoke-Git $repo @('add', 'login.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'Login work'))
        [void](Invoke-Git $repo @('branch', '-m', 'feature/login'))
        [void](Invoke-Git $repo @('switch', 'main'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/signup'))
        Write-TestFile (Join-Path $repo 'signup.txt') 'signup'
        [void](Invoke-Git $repo @('add', 'signup.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'Signup work'))
        [void](Invoke-Git $repo @('push', '-u', 'origin', 'feature/signup'))
        [void](Invoke-Git $repo @('switch', 'main'))
        [void](Invoke-Git $repo @('merge', '--ff-only', 'feature/signup'))
        [void](Invoke-Git $repo @('branch', '-d', 'feature/signup'))
        [void](Invoke-Git $repo @('push', 'origin', '--delete', 'feature/signup'))
        $branches = (Invoke-Git $repo @('branch', '--list')) -join "`n"
        Assert-True ($branches.Contains('feature/login') -and -not $branches.Contains('feature/signup')) 'Local branch rename or deletion failed.'
        Assert-True (-not (((Invoke-Git $repo @('branch', '-r')) -join "`n").Contains('feature/signup'))) 'Remote branch was not deleted.'
    }

    Invoke-Scenario 13 'Fast-forward search feature without a merge commit' {
        $repo = Join-Path $script:Root 'q13'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'base.txt') 'C1'
        [void](Invoke-Git $repo @('add', 'base.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C1'))
        Write-TestFile (Join-Path $repo 'base.txt') 'C2'
        [void](Invoke-Git $repo @('commit', '-am', 'C2'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/search'))
        Write-TestFile (Join-Path $repo 'feature.txt') 'C3'
        [void](Invoke-Git $repo @('add', 'feature.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C3'))
        Write-TestFile (Join-Path $repo 'feature.txt') 'C3 and C4'
        [void](Invoke-Git $repo @('commit', '-am', 'C4'))
        [void](Invoke-Git $repo @('switch', 'main'))
        [void](Invoke-Git $repo @('merge', '--ff-only', 'feature/search'))
        $parents = (Invoke-Git $repo @('rev-list', '--parents', '-n', '1', 'HEAD')) -join ' '
        Assert-Equal '2' ([string]($parents -split ' ').Count) 'Fast-forward unexpectedly created a merge commit.'
    }

    Invoke-Scenario 14 'Create an explicit two-parent merge commit' {
        $repo = Join-Path $script:Root 'q14'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'common.txt') 'C2'
        [void](Invoke-Git $repo @('add', 'common.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C2'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/reports'))
        Write-TestFile (Join-Path $repo 'reports.txt') 'reports'
        [void](Invoke-Git $repo @('add', 'reports.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C4'))
        Write-TestFile (Join-Path $repo 'reports.txt') 'reports module'
        [void](Invoke-Git $repo @('commit', '-am', 'C5'))
        [void](Invoke-Git $repo @('switch', 'main'))
        Write-TestFile (Join-Path $repo 'tax.txt') 'fix tax calculation'
        [void](Invoke-Git $repo @('add', 'tax.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'fix tax calculation'))
        [void](Invoke-Git $repo @('merge', '--no-ff', '-m', 'Merge feature/reports into main', 'feature/reports'))
        $parents = (Invoke-Git $repo @('rev-list', '--parents', '-n', '1', 'HEAD')) -join ' '
        Assert-Equal '3' ([string]($parents -split ' ').Count) 'Merge commit does not have two parents.'
        Assert-Equal 'Merge feature/reports into main' ((Invoke-Git $repo @('show', '-s', '--format=%s', 'HEAD')) -join '') 'Merge message mismatch.'
    }

    Invoke-Scenario 15 'Resolve title conflict and complete merge' {
        $repo = Join-Path $script:Root 'q15'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'index.html') "<title>TechSoft</title>`n"
        [void](Invoke-Git $repo @('add', 'index.html'))
        [void](Invoke-Git $repo @('commit', '-m', 'Initial title'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/footer'))
        Write-TestFile (Join-Path $repo 'index.html') "<title>TechSoft Student Portal</title>`n"
        [void](Invoke-Git $repo @('commit', '-am', 'Update portal title'))
        [void](Invoke-Git $repo @('switch', 'main'))
        Write-TestFile (Join-Path $repo 'index.html') "<title>TechSoft Portal</title>`n"
        [void](Invoke-Git $repo @('commit', '-am', 'Update main title'))
        [void](Invoke-GitExpectedFailure $repo @('merge', 'feature/footer'))
        $conflicts = (Invoke-Git $repo @('diff', '--name-only', '--diff-filter=U')) -join "`n"
        Assert-True ($conflicts.Contains('index.html')) 'Expected title conflict did not occur.'
        Write-TestFile (Join-Path $repo 'index.html') "<title>TechSoft Student Portal</title>`n"
        [void](Invoke-Git $repo @('add', 'index.html'))
        [void](Invoke-Git $repo @('commit', '--no-edit'))
        $resolved = Get-Content -LiteralPath (Join-Path $repo 'index.html') -Raw
        Assert-True ($resolved.Contains('TechSoft Student Portal') -and -not $resolved.Contains('<<<<<<<')) 'Title conflict was not fully resolved.'
    }

    Invoke-Scenario 16 'Abort a conflicted merge and restore clean main' {
        $repo = Join-Path $script:Root 'q16'
        New-TestRepository $repo
        foreach ($file in @('cart.c', 'payment.c', 'orders.c')) {
            Write-TestFile (Join-Path $repo $file) 'base'
        }
        [void](Invoke-Git $repo @('add', '.'))
        [void](Invoke-Git $repo @('commit', '-m', 'Initial payment app'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/payment'))
        foreach ($file in @('cart.c', 'payment.c', 'orders.c')) {
            Write-TestFile (Join-Path $repo $file) 'payment feature'
        }
        [void](Invoke-Git $repo @('commit', '-am', 'Payment feature'))
        [void](Invoke-Git $repo @('switch', 'main'))
        foreach ($file in @('cart.c', 'payment.c', 'orders.c')) {
            Write-TestFile (Join-Path $repo $file) 'main changes'
        }
        [void](Invoke-Git $repo @('commit', '-am', 'Main changes'))
        $before = (Invoke-Git $repo @('rev-parse', 'HEAD')) -join ''
        [void](Invoke-GitExpectedFailure $repo @('merge', 'feature/payment'))
        $conflicts = (Invoke-Git $repo @('diff', '--name-only', '--diff-filter=U')) -join "`n"
        foreach ($file in @('cart.c', 'payment.c', 'orders.c')) {
            Assert-True ($conflicts.Contains($file)) "Expected conflict missing: $file"
        }
        [void](Invoke-Git $repo @('merge', '--abort'))
        Assert-Equal $before ((Invoke-Git $repo @('rev-parse', 'HEAD')) -join '') 'Abort did not restore the pre-merge commit.'
        Assert-Equal '' ((Invoke-Git $repo @('status', '--porcelain')) -join '') 'Working tree is not clean after abort.'
    }

    Invoke-Scenario 17 'Rebase unpublished profile commits and fast-forward main' {
        $repo = Join-Path $script:Root 'q17'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'base.txt') 'C1'
        [void](Invoke-Git $repo @('add', 'base.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C1'))
        Write-TestFile (Join-Path $repo 'base.txt') 'C2'
        [void](Invoke-Git $repo @('commit', '-am', 'C2'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/profile'))
        Write-TestFile (Join-Path $repo 'profile1.txt') 'P1'
        [void](Invoke-Git $repo @('add', 'profile1.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'P1'))
        Write-TestFile (Join-Path $repo 'profile2.txt') 'P2'
        [void](Invoke-Git $repo @('add', 'profile2.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'P2'))
        [void](Invoke-Git $repo @('switch', 'main'))
        Write-TestFile (Join-Path $repo 'main3.txt') 'C3'
        [void](Invoke-Git $repo @('add', 'main3.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C3'))
        Write-TestFile (Join-Path $repo 'main4.txt') 'C4'
        [void](Invoke-Git $repo @('add', 'main4.txt'))
        [void](Invoke-Git $repo @('commit', '-m', 'C4'))
        [void](Invoke-Git $repo @('switch', 'feature/profile'))
        [void](Invoke-Git $repo @('rebase', 'main'))
        [void](Invoke-Git $repo @('switch', 'main'))
        [void](Invoke-Git $repo @('merge', '--ff-only', 'feature/profile'))
        $log = (Invoke-Git $repo @('log', '--format=%s', '--reverse')) -join ','
        Assert-Equal 'C1,C2,C3,C4,P1,P2' $log 'Rebased history does not have the requested order.'
    }

    Invoke-Scenario 18 'Resolve discount conflict and continue rebase' {
        $repo = Join-Path $script:Root 'q18'
        New-TestRepository $repo
        Write-TestFile (Join-Path $repo 'pricing.c') "#define DISCOUNT_RATE 5`n"
        [void](Invoke-Git $repo @('add', 'pricing.c'))
        [void](Invoke-Git $repo @('commit', '-m', 'Initial pricing'))
        [void](Invoke-Git $repo @('switch', '-c', 'feature/discount'))
        Write-TestFile (Join-Path $repo 'pricing.c') "#define DISCOUNT_RATE 15`n"
        [void](Invoke-Git $repo @('commit', '-am', 'Increase discount to 15'))
        [void](Invoke-Git $repo @('switch', 'main'))
        Write-TestFile (Join-Path $repo 'pricing.c') "#define DISCOUNT_RATE 10`n"
        [void](Invoke-Git $repo @('commit', '-am', 'Set discount to 10'))
        [void](Invoke-Git $repo @('switch', 'feature/discount'))
        [void](Invoke-GitExpectedFailure $repo @('rebase', 'main'))
        Write-TestFile (Join-Path $repo 'pricing.c') "#define DISCOUNT_RATE 15`n"
        [void](Invoke-Git $repo @('add', 'pricing.c'))
        [void](Invoke-Git $repo @('-c', 'core.editor=true', 'rebase', '--continue'))
        Assert-Equal '#define DISCOUNT_RATE 15' ((Get-Content -LiteralPath (Join-Path $repo 'pricing.c')) -join '') 'Rebase resolution has the wrong rate.'
        [void](Invoke-Git $repo @('merge-base', '--is-ancestor', 'main', 'feature/discount'))
    }

    Invoke-Scenario 19 'Merge latest main into shared feature and push without rewriting' {
        $origin = Join-Path $script:Root 'q19-origin.git'
        $seed = Join-Path $script:Root 'q19-seed'
        $creator = Join-Path $script:Root 'q19-creator'
        $teammate = Join-Path $script:Root 'q19-teammate'
        New-BareRepository $origin
        New-TestRepository $seed
        Write-TestFile (Join-Path $seed 'base.txt') 'base'
        [void](Invoke-Git $seed @('add', 'base.txt'))
        [void](Invoke-Git $seed @('commit', '-m', 'Initial'))
        [void](Invoke-Git $seed @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $seed @('push', '-u', 'origin', 'main'))
        [void](Invoke-Git $script:Root @('clone', $origin, 'q19-creator'))
        [void](Invoke-Git $creator @('config', 'user.name', 'Creator'))
        [void](Invoke-Git $creator @('config', 'user.email', 'creator@example.invalid'))
        [void](Invoke-Git $creator @('switch', '-c', 'feature/api'))
        Write-TestFile (Join-Path $creator 'api.txt') 'api'
        [void](Invoke-Git $creator @('add', 'api.txt'))
        [void](Invoke-Git $creator @('commit', '-m', 'API work'))
        [void](Invoke-Git $creator @('push', '-u', 'origin', 'feature/api'))
        [void](Invoke-Git $script:Root @('clone', $origin, 'q19-teammate'))
        [void](Invoke-Git $teammate @('config', 'user.name', 'Teammate'))
        [void](Invoke-Git $teammate @('config', 'user.email', 'teammate@example.invalid'))
        Write-TestFile (Join-Path $teammate 'main.txt') 'main update'
        [void](Invoke-Git $teammate @('add', 'main.txt'))
        [void](Invoke-Git $teammate @('commit', '-m', 'Main update'))
        [void](Invoke-Git $teammate @('push', 'origin', 'main'))
        [void](Invoke-Git $creator @('fetch', 'origin'))
        $remoteOnly = (Invoke-Git $creator @('log', '--oneline', 'HEAD..origin/main')) -join "`n"
        Assert-True ($remoteOnly.Contains('Main update')) 'Updated origin/main commit was not reviewed before merge.'
        [void](Invoke-Git $creator @('merge', 'origin/main'))
        [void](Invoke-Git $creator @('push', 'origin', 'feature/api'))
        [void](Invoke-Git $teammate @('fetch', 'origin'))
        [void](Invoke-Git $teammate @('switch', '--track', 'origin/feature/api'))
        [void](Invoke-Git $teammate @('pull', '--ff-only', 'origin', 'feature/api'))
        Assert-True (Test-Path -LiteralPath (Join-Path $teammate 'main.txt')) 'Shared collaborator did not receive main changes.'
        Assert-True (Test-Path -LiteralPath (Join-Path $teammate 'api.txt')) 'Shared collaborator did not retain API work.'
    }

    Invoke-Scenario 20 'Release invoice feature through isolated bare remote with synchronized main' {
        $origin = Join-Path $script:Root 'q20-origin.git'
        $seed = Join-Path $script:Root 'q20-seed'
        $work = Join-Path $script:Root 'q20-work'
        $teammate = Join-Path $script:Root 'q20-teammate'
        New-BareRepository $origin
        New-TestRepository $seed
        Write-TestFile (Join-Path $seed 'invoice.c') "Invoice mode: base`n"
        [void](Invoke-Git $seed @('add', 'invoice.c'))
        [void](Invoke-Git $seed @('commit', '-m', 'Initial invoice'))
        [void](Invoke-Git $seed @('remote', 'add', 'origin', $origin))
        [void](Invoke-Git $seed @('push', '-u', 'origin', 'main'))
        [void](Invoke-Git $script:Root @('clone', $origin, 'q20-work'))
        [void](Invoke-Git $work @('config', 'user.name', 'Invoice Developer'))
        [void](Invoke-Git $work @('config', 'user.email', 'invoice@example.invalid'))
        [void](Invoke-Git $work @('switch', '-c', 'feature/invoice'))
        Write-TestFile (Join-Path $work 'invoice.c') "Invoice mode: generation enabled`n"
        [void](Invoke-Git $work @('commit', '-am', 'Add invoice generation'))
        [void](Invoke-Git $script:Root @('clone', $origin, 'q20-teammate'))
        [void](Invoke-Git $teammate @('config', 'user.name', 'Invoice Teammate'))
        [void](Invoke-Git $teammate @('config', 'user.email', 'teammate@example.invalid'))
        Write-TestFile (Join-Path $teammate 'invoice.c') "Invoice mode: tax rounding fix`n"
        [void](Invoke-Git $teammate @('commit', '-am', 'Fix invoice tax rounding'))
        [void](Invoke-Git $teammate @('push', 'origin', 'main'))
        [void](Invoke-Git $work @('fetch', 'origin'))
        [void](Invoke-GitExpectedFailure $work @('merge', 'origin/main'))
        Write-TestFile (Join-Path $work 'invoice.c') "Invoice mode: generation enabled; tax rounding fix`n"
        [void](Invoke-Git $work @('add', 'invoice.c'))
        [void](Invoke-Git $work @('commit', '-m', 'Merge origin/main into feature/invoice'))
        [void](Invoke-Git $work @('push', '-u', 'origin', 'feature/invoice'))
        [void](Invoke-Git $work @('switch', 'main'))
        [void](Invoke-Git $work @('fetch', 'origin'))
        [void](Invoke-Git $work @('pull', '--ff-only', 'origin', 'main'))
        [void](Invoke-Git $work @('merge', '--no-ff', '-m', 'Merge feature/invoice into main', 'feature/invoice'))
        [void](Invoke-Git $work @('push', 'origin', 'main'))
        [void](Invoke-Git $work @('branch', '-d', 'feature/invoice'))
        [void](Invoke-Git $work @('push', 'origin', '--delete', 'feature/invoice'))
        $invoice = Get-Content -LiteralPath (Join-Path $work 'invoice.c') -Raw
        Assert-True ($invoice.Contains('generation enabled') -and $invoice.Contains('tax rounding fix')) 'Final invoice does not retain both changes.'
        Assert-Equal 'Merge feature/invoice into main' ((Invoke-Git $work @('show', '-s', '--format=%s', 'HEAD')) -join '') 'Release merge commit is missing.'
        Assert-Equal '' ((Invoke-Git $work @('status', '--porcelain')) -join '') 'Release working tree is not clean.'
        $remoteBranch = & git ls-remote --heads $origin 'refs/heads/feature/invoice' 2>&1
        if ($LASTEXITCODE -ne 0) { throw "Local remote branch verification failed: $($remoteBranch -join ' ')" }
        Assert-Equal '' ($remoteBranch -join '') 'Remote feature branch was not deleted.'
    }
} finally {
    if (Test-Path -LiteralPath $script:Root) {
        Remove-Item -LiteralPath $script:Root -Recurse -Force
    }
}

Write-Host ''
Write-Host 'Scenario verification summary:'
$script:Results | Format-Table -AutoSize
$failed = @($script:Results | Where-Object { $_.Status -eq 'FAIL' }).Count
$passed = @($script:Results | Where-Object { $_.Status -eq 'PASS' }).Count
Write-Host ("Passed: {0}; Failed: {1}" -f $passed, $failed)
if ($failed -gt 0) {
    exit 1
}
