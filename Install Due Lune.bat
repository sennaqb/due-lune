@echo off
title Due Lune installer
set "DL_SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:DL_SELF); $m='#DL'+'START#'; & ([scriptblock]::Create($t.Substring($t.LastIndexOf($m)+$m.Length)))"
exit /b
#DLSTART#
# Due Lune installer. Sets up ClassicUO + Razor Enhanced for Due Lune.
# Nothing in your Ultima Online folder is changed. No admin rights needed.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072

$Server   = 'duelune.playit.plus'
$Port     = 20248
$MinUO    = [version]'7.0.117.0'
$CuoUrl   = 'https://github.com/ClassicUO/ClassicUO/releases/download/ClassicUO-main-release/ClassicUO-win-x64-release.zip'
$RazorUrl = 'https://github.com/UltimaTools/RazorEnhanced/releases/download/v1.0.0.15/RazorEnhanced-1.0.0.15.zip'
$RazorSha = 'C2EA3225B89886A7795BEFF0FFF7CA475AD0452E2C86078FBBA07660272E1986'
$EaUrl    = 'https://downloads.eamythic.com/uo/installers/UOClassicSetup_7_0_24_0.exe'
$PollSec  = 3
$SkillFiles = @{
    'skills.mul' = 'AEFsY2hlbXkAAUFuYXRvbXkAAUFuaW1hbCBMb3JlAAFJdGVtIElkZW50aWZpY2F0aW9uAAFBcm1zIExvcmUAAFBhcnJ5aW5nAAFCZWdnaW5nAABCbGFja3NtaXRoeQAAQm93Y3JhZnQvRmxldGNoaW5nAAFQZWFjZW1ha2luZwAAQ2FtcGluZwAAQ2FycGVudHJ5AAFDYXJ0b2dyYXBoeQAAQ29va2luZwABRGV0ZWN0aW5nIEhpZGRlbgABRGlzY29yZGFuY2UAAUV2YWx1YXRpbmcgSW50ZWxsaWdlbmNlAABIZWFsaW5nAABGaXNoaW5nAAFGb3JlbnNpYyBFdmFsdWF0aW9uAABIZXJkaW5nAAFIaWRpbmcAAVByb3ZvY2F0aW9uAAFJbnNjcmlwdGlvbgAATG9ja3BpY2tpbmcAAE1hZ2VyeQAAUmVzaXN0aW5nIFNwZWxscwAAVGFjdGljcwAAU25vb3BpbmcAAE11c2ljaWFuc2hpcAABUG9pc29uaW5nAABBcmNoZXJ5AAFTcGlyaXQgU3BlYWsAAVN0ZWFsaW5nAABUYWlsb3JpbmcAAUFuaW1hbCBUYW1pbmcAAVRhc3RlIElkZW50aWZpY2F0aW9uAABUaW5rZXJpbmcAAVRyYWNraW5nAABWZXRlcmluYXJ5AABTd29yZHNtYW5zaGlwAABNYWNlIEZpZ2h0aW5nAABGZW5jaW5nAABXcmVzdGxpbmcAAEx1bWJlcmphY2tpbmcAAE1pbmluZwABTWVkaXRhdGlvbgABU3RlYWx0aAABUmVtb3ZlIFRyYXAAAE5lY3JvbWFuY3kAAEZvY3VzAABDaGl2YWxyeQAAQnVzaGlkbwAATmluaml0c3UAAFNwZWxsd2VhdmluZwAARmFybWluZwAAAUltYnVpbmcAAE15c3RpY2lzbQA='
    'Skills.idx' = 'AAAAAAkAAAAPAAAACQAAAAkAAAANAAAAEgAAAA0AAAANAAAAHwAAABUAAAANAAAANAAAAAsAAAANAAAAPwAAAAoAAAANAAAASQAAAAkAAAANAAAAUgAAAA0AAAANAAAAXwAAABQAAAANAAAAcwAAAA0AAAANAAAAgAAAAAkAAAAPAAAAiQAAAAsAAAANAAAAlAAAAA0AAAANAAAAoQAAAAkAAAANAAAAqgAAABIAAAANAAAAvAAAAA0AAAAOAAAAyQAAABkAAAANAAAA4gAAAAkAAAANAAAA6wAAAAkAAAANAAAA9AAAABUAAAANAAAACQEAAAkAAAANAAAAEgEAAAgAAAANAAAAGgEAAA0AAAANAAAAJwEAAA0AAAANAAAANAEAAA0AAAANAAAAQQEAAAgAAAAOAAAASQEAABIAAAANAAAAWwEAAAkAAAANAAAAZAEAAAoAAAANAAAAbgEAAA4AAAANAAAAfAEAAAsAAAANAAAAhwEAAAkAAAANAAAAkAEAAA4AAAANAAAAngEAAAoAAAAOAAAAqAEAAAsAAAANAAAAswEAAA8AAAANAAAAwgEAABYAAAANAAAA2AEAAAsAAAANAAAA4wEAAAoAAAANAAAA7QEAAAwAAAANAAAA+QEAAA8AAAANAAAACAIAAA8AAAANAAAAFwIAAAkAAAANAAAAIAIAAAsAAAANAAAAKwIAAA8AAAACAAAAOgIAAAgAAAACAAAAQgIAAAwAAAABAAAATgIAAAkAAAABAAAAVwIAAA0AAAABAAAAZAIAAAwAAAABAAAAcAIAAAcAAAADAAAAdwIAAAoAAAABAAAAgQIAAAkAAAABAAAAigIAAAoAAAABAAAAlAIAAA4AAAABAAAAtQIAAAsAAAABAAAArAIAAAkAAAABAAAAogIAAAoAAAABAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA/////wAAAAAAAAAA'
    'skillgrp.mul' = 'BwAAAENvbWJhdAAAAAAAAAAAAAAAVHJhZGUgU2tpbGxzAAAAAABNYWdpYwAAAAAAAAAAAAAAAFdpbGRlcm5lc3MAAAAAAAAAVGhpZXZpbmcAAAAAAAAAAABCYXJkAAAAAAAAAAAAAAAAAAIAAAABAAAABAAAAAAAAAAAAAAAAQAAAAAAAAACAAAAAgAAAAYAAAAAAAAAAgAAAAAAAAACAAAABQAAAAYAAAADAAAAAQAAAAQAAAAAAAAABAAAAAUAAAAGAAAAAgAAAAUAAAADAAAAAwAAAAEAAAAFAAAABgAAAAUAAAABAAAAAwAAAAUAAAACAAAABAAAAAAAAAACAAAABAAAAAQAAAABAAAAAQAAAAEAAAABAAAAAgAAAAIAAAADAAAABQAAAAUAAAADAAAAAQAAAAMAAAADAAAAAwAAAAMAAAADAAAAAwAAAAIAAAA='
}

if (-not $Root) { $Root = Join-Path $env:LOCALAPPDATA 'Due Lune' }
$Cuo   = Join-Path $Root 'ClassicUO'
$Razor = Join-Path $Cuo 'Data\Plugins\RazorEnhanced'
$Files = Join-Path $Root 'DueLuneFiles'
$Tmp   = Join-Path $Root 'download'

$Updater = @'
# Due Lune updater. Runs from the desktop shortcut, then starts the game.
# It only fetches Due Lune data files. It never downloads programs or scripts.
# If anything goes wrong it changes nothing and starts the game anyway.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072

$Base  = 'https://sennaqb.github.io/due-lune/update'
$Root  = $PSScriptRoot
$Cuo   = Join-Path $Root 'ClassicUO'
$Files = Join-Path $Root 'DueLuneFiles'
$Tmp   = Join-Path $Root 'update-download'
$Seen  = Join-Path $Root 'update-version.txt'

function Say($t, $c = 'Gray') { Write-Host $t -ForegroundColor $c }
function Write-Utf8($path, $text) { [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding $false)) }
function Get-Sha($path) { (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash }

function Test-Running {
    [bool](Get-Process ClassicUO -ErrorAction SilentlyContinue |
        Where-Object { $_.Path -and $_.Path.StartsWith($Cuo, [StringComparison]::OrdinalIgnoreCase) })
}

function Get-Url($rel, $out, $tag, $small) {
    $url = "$Base/" + ((($rel -split '/') | ForEach-Object { [Uri]::EscapeDataString($_) }) -join '/')
    if ($Base -like 'http*') { $url += "?v=$tag" }
    $curl = Get-Command curl.exe -ErrorAction SilentlyContinue
    if ($curl) {
        if ($small) { & $curl.Source -L --fail --silent --connect-timeout 5 --max-time 10 -o $out $url }
        else { & $curl.Source -L --fail --retry 2 --connect-timeout 10 --speed-limit 1000 --speed-time 20 --progress-bar -o $out $url }
        if ($LASTEXITCODE -ne 0) { throw "could not download $rel" }
    } else { (New-Object Net.WebClient).DownloadFile($url, $out) }
}

# Turns the manifest into a list of safe targets. Anything unexpected stops the update.
function Get-Plan($m) {
    foreach ($f in @($m.files)) {
        $n = "$($f.name)"
        if ("$($f.sha256)" -notmatch '^[0-9A-Fa-f]{64}$') { throw "bad checksum for $n" }
        if ($f.to -eq 'files') {
            if ($n -notmatch '^[A-Za-z0-9][A-Za-z0-9_-]*\.(mul|idx|uop|enu|def)$') { throw "file not allowed: $n" }
            $dest = Join-Path $Files $n
        } elseif ($f.to -eq 'client') {
            if ($n -notmatch '^Data/([A-Za-z0-9][A-Za-z0-9 _-]*/)*[A-Za-z0-9][A-Za-z0-9 _-]*\.(json|xml|txt)$') { throw "file not allowed: $n" }
            $dest = Join-Path $Cuo $n
        } else { throw "file not allowed: $n" }
        New-Object PSObject -Property @{ Name = $n; To = "$($f.to)"; Sha = "$($f.sha256)"; Dest = $dest; Temp = '' }
    }
}

function Update-DueLune {
    if (Test-Running) { return }
    if (Test-Path -LiteralPath $Tmp) { Remove-Item -LiteralPath $Tmp -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $Tmp, $Files | Out-Null

    $mf = Join-Path $Tmp 'manifest.json'
    Get-Url 'manifest.json' $mf ([DateTime]::UtcNow.Ticks) $true
    $m = Get-Content -LiteralPath $mf -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($m.format -ne 1) {
        Say 'Due Lune has a new installer. Get it from sennaqb.github.io/due-lune' Yellow
        Start-Sleep -Seconds 6
        return
    }
    $ip = "$($m.server.ip)"; $port = [int]$m.server.port
    if ($ip -notmatch '^[A-Za-z0-9.-]+$' -or $port -lt 1 -or $port -gt 65535) { throw 'bad server address' }

    $plan = @(Get-Plan $m)
    $todo = @($plan | Where-Object {
        if (-not (Test-Path -LiteralPath $_.Dest)) { $true }
        elseif ($_.To -eq 'client') { $false }      # the player's own copy is never replaced
        else { (Get-Sha $_.Dest) -ne $_.Sha }
    })

    # Everything is downloaded and checked before any file is touched.
    $i = 0
    foreach ($f in $todo) {
        $i++
        Say "Updating $i of $($todo.Count): $($f.Name)" Cyan
        $f.Temp = Join-Path $Tmp "$i.new"
        Get-Url "$($f.To)/$($f.Name)" $f.Temp $f.Sha $false
        if ((Get-Sha $f.Temp) -ne $f.Sha) { throw "$($f.Name) arrived damaged" }
    }
    if ($todo.Count -and (Test-Running)) { return }

    $ovr = Join-Path $Files 'overrides.txt'
    $sf  = Join-Path $Cuo 'settings.json'
    $s   = Get-Content -LiteralPath $sf -Raw -Encoding UTF8 | ConvertFrom-Json
    $map = (@($plan | Where-Object { $_.To -eq 'files' } | ForEach-Object { "$($_.Name)=$($_.Dest)" }) -join "`r`n") + "`r`n"

    $done = @()
    try {
        foreach ($f in $todo) {
            New-Item -ItemType Directory -Force -Path (Split-Path -Parent $f.Dest) | Out-Null
            $bak = ''
            if (Test-Path -LiteralPath $f.Dest) { $bak = "$($f.Temp).old"; Copy-Item -LiteralPath $f.Dest -Destination $bak }
            $done += New-Object PSObject -Property @{ Dest = $f.Dest; Bak = $bak }
            Copy-Item -LiteralPath $f.Temp -Destination $f.Dest -Force
        }
        if (-not (Test-Path -LiteralPath $ovr) -or [IO.File]::ReadAllText($ovr) -ne $map) { Write-Utf8 $ovr $map }
        if ($s.ip -ne $ip -or $s.port -ne $port -or $s.files_override -ne $ovr) {
            foreach ($p in @(@('ip', $ip), @('port', $port), @('files_override', $ovr))) {
                $s | Add-Member -NotePropertyName $p[0] -NotePropertyValue $p[1] -Force
            }
            Write-Utf8 "$sf.new" ($s | ConvertTo-Json -Depth 8)
            Move-Item -LiteralPath "$sf.new" -Destination $sf -Force
        }
    } catch {
        foreach ($d in $done) {
            if ($d.Bak) { Copy-Item -LiteralPath $d.Bak -Destination $d.Dest -Force -ErrorAction SilentlyContinue }
            else { Remove-Item -LiteralPath $d.Dest -Force -ErrorAction SilentlyContinue }
        }
        throw
    }

    $old = if (Test-Path -LiteralPath $Seen) { [IO.File]::ReadAllText($Seen).Trim() } else { '' }
    if ($old -ne "$($m.version)") {
        Write-Utf8 $Seen "$($m.version)"
        if ($todo.Count) { Say "Updated to $($m.version)." Green }
        if ($m.note) { Say "$($m.note)"; Start-Sleep -Seconds 3 }
    }
}

try { $Host.UI.RawUI.WindowTitle = 'Due Lune' } catch { }
Say 'Due Lune: checking for updates...'
try { Update-DueLune }
catch {
    Say "Update skipped: $($_.Exception.Message). Starting the game with what you have." Yellow
    Start-Sleep -Seconds 2
}
Remove-Item -LiteralPath $Tmp -Recurse -Force -ErrorAction SilentlyContinue

$exe = Join-Path $Cuo 'ClassicUO.exe'
if (-not $DLNoStart) {
    try { Start-Process -FilePath $exe -WorkingDirectory $Cuo }
    catch {
        Say "The game did not start: $($_.Exception.Message)" Red
        Say 'Run the Due Lune installer again, or ask in Discord: discord.gg/Ey3dtA2NGM' Yellow
        Read-Host 'Press Enter to close' | Out-Null
    }
}
'@

function Say($t, $c = 'Gray') { Write-Host $t -ForegroundColor $c }

function Get-UOVersion($dir) {
    $v = (Get-Item -LiteralPath (Join-Path $dir 'client.exe')).VersionInfo
    [version]"$($v.FileMajorPart).$($v.FileMinorPart).$($v.FileBuildPart).$($v.FilePrivatePart)"
}

# 'ok', 'old' (needs EA's patcher) or 'no' (not a UO folder)
function Test-UO($dir) {
    if (-not $dir -or -not (Test-Path -LiteralPath (Join-Path $dir 'client.exe'))) {
        if ($dir -and (Test-Path -LiteralPath (Join-Path $dir 'UO.exe'))) { return 'old' }
        return 'no'
    }
    foreach ($f in 'tiledata.mul', 'hues.mul', 'Cliloc.enu', 'MainMisc.uop', 'map0LegacyMUL.uop', 'artLegacyMUL.uop', 'gumpartLegacyMUL.uop') {
        if (-not (Test-Path -LiteralPath (Join-Path $dir $f))) { return 'old' }
    }
    if ((Get-UOVersion $dir) -lt $MinUO) { return 'old' }
    'ok'
}

function Get-UOCandidates {
    $list = @()
    # the older Due Lune kit keeps the game files in "Data" next to this file
    if ($env:DL_SELF) { $list += Join-Path (Split-Path -Parent $env:DL_SELF) 'Data' }
    $s = Join-Path $Cuo 'settings.json'
    if (Test-Path -LiteralPath $s) {
        try { $list += (Get-Content -LiteralPath $s -Raw -Encoding UTF8 | ConvertFrom-Json).ultimaonlinedirectory } catch { }
    }
    foreach ($k in 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
                   'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
                   'HKLM:\SOFTWARE\WOW6432Node\Electronic Arts\EA Games\*',
                   'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\UO.exe',
                   'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\App Paths\UO.exe',
                   'HKLM:\SOFTWARE\WOW6432Node\Origin Worlds Online\*\*') {
        Get-ItemProperty $k -ErrorAction SilentlyContinue |
            Where-Object { "$($_.DisplayName) $($_.PSPath)" -match 'Ultima Online|UO\.exe' } |
            ForEach-Object {
                $list += $_.InstallLocation; $list += $_.InstallDir; $list += $_.InstCDPath; $list += $_.Path
                if ($_.ExePath) { $list += Split-Path -Parent $_.ExePath }
                if ($_.UninstallString) { $u = $_.UninstallString.Trim('"'); if ($u -match '^(.+)\\[^\\]+$') { $list += $Matches[1] } }
            }
    }
    foreach ($b in ${env:ProgramFiles(x86)}, $env:ProgramFiles) {
        if ($b) { $list += Join-Path $b 'Electronic Arts\Ultima Online Classic' }
    }
    $list | Where-Object { $_ } | ForEach-Object { "$_".Trim('"').TrimEnd('\') } | Select-Object -Unique
}

function Find-UO {
    $old = $null
    foreach ($d in Get-UOCandidates) {
        switch (Test-UO $d) { 'ok' { return @{ Dir = $d; State = 'ok' } } 'old' { if (-not $old) { $old = $d } } }
    }
    if ($old) { return @{ Dir = $old; State = 'old' } }
    @{ Dir = $null; State = 'no' }
}

function Get-File($url, $out) {
    $part = "$out.part"
    $curl = Get-Command curl.exe -ErrorAction SilentlyContinue
    if ($curl) {
        & $curl.Source -L --fail --retry 3 --progress-bar -o $part $url
        if ($LASTEXITCODE -ne 0) { throw "Download failed: $url" }
    } else {
        (New-Object Net.WebClient).DownloadFile($url, $part)
    }
    Move-Item -LiteralPath $part -Destination $out -Force
}

# Opens an EA program. False if the player clicked No on the Windows permission box.
function Start-Safe($exe, $dir, $wait) {
    try { Start-Process -FilePath $exe -WorkingDirectory $dir -Wait:$wait; return $true }
    catch {
        Say "It did not open: $($_.Exception.Message)" Yellow
        Read-Host 'If Windows asked for permission, choose Yes this time. Press Enter to try again' | Out-Null
        return $false
    }
}

function Get-Updater { @(Get-Process -Name 'UO', 'UO.bin', 'client' -ErrorAction SilentlyContinue) }

# Watches EA's updater. True when the game files are complete, false if it was closed early.
function Wait-Update($dir) {
    $gone = 0; $good = 0; $shown = ''
    while ($true) {
        Start-Sleep -Seconds $PollSec
        $p = Get-Updater
        $title = ($p | ForEach-Object { $_.MainWindowTitle }) -join ' '
        $pct = if ($title -match '(\d+)%') { [int]$Matches[1] } else { -1 }
        if ($pct -ge 0 -and "$pct" -ne $shown) { $shown = "$pct"; Write-Host "`r      EA updater: $pct%   " -NoNewline }
        # finished: the updater says 100%, has started the game, or has closed, and every file is there
        $over = ($pct -eq 100) -or ($p | Where-Object { $_.Name -eq 'client' }) -or (-not $p)
        if ($over -and (Test-UO $dir) -eq 'ok') { $good++ } else { $good = 0 }
        if ($good -ge 2) { Write-Host ''; return $true }
        if ($p) { $gone = 0 } else { $gone++ }
        if ($gone -ge 6) { Write-Host ''; return $false }
    }
}

function Resolve-UO {
    while ($true) {
        $uo = Find-UO
        if ($uo.State -eq 'ok') { return $uo.Dir }
        if ($uo.State -eq 'no') {
            Say ''
            Say 'Ultima Online was not found on this PC.' Yellow
            $a = Read-Host "Press Enter to get EA's free official installer, or paste your UO folder if you have one"
            if ($a) {
                $a = $a.Trim().Trim('"').TrimEnd('\')
                $st = Test-UO $a
                if ($st -eq 'ok') { return $a }
                if ($st -eq 'no') { Say 'That folder has no Ultima Online in it.' Yellow; continue }
                $uo = @{ Dir = $a; State = 'old' }
            } else {
                $exe = Join-Path $Tmp 'UOClassicSetup.exe'
                Say 'Downloading the EA installer...'
                Get-File $EaUrl $exe
                Say 'Click through the EA installer. Windows will ask for permission; that is normal.' Cyan
                if (-not (Start-Safe $exe $Tmp $true)) { continue }
                Read-Host 'Press Enter here when the EA installer has finished' | Out-Null
                $uo = Find-UO
                if ($uo.State -eq 'ok') { return $uo.Dir }
                if ($uo.State -eq 'no') { continue }
            }
        }
        Say ''
        Say "Ultima Online needs its game files downloaded or updated: $($uo.Dir)" Yellow
        Say "EA's updater opens now. Windows asks for permission first: click Yes." Cyan
        Say 'Let it finish. It is a big download, so this is the long part.'
        Say 'This window carries on by itself when it is done. You do NOT need an EA account or to press Play there.' Cyan
        $upd = Join-Path $uo.Dir 'UO.exe'
        if (Test-Path -LiteralPath $upd) { if (-not (Start-Safe $upd $uo.Dir $false)) { continue } }
        else {
            Say 'No UO.exe there. Install UO from uo.com/client-download, then come back here.' Yellow
            Read-Host 'Press Enter here once it is installed' | Out-Null; continue }
        if (Wait-Update $uo.Dir) {
            Say "Game files are ready. You can close EA's updater." Green
            return $uo.Dir
        }
        Read-Host "EA's updater closed before it finished. Press Enter to open it again; it picks up where it stopped" | Out-Null
    }
}

function Write-Utf8($path, $text) { [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding $false)) }

function Install-DueLune {
    Say ''
    Say '  DUE LUNE' Cyan
    Say '  Sets up the game and Razor Enhanced. Your UO folder is not changed.'
    Say ''
    if (Get-Process ClassicUO -ErrorAction SilentlyContinue | Where-Object { $_.Path -and $_.Path.StartsWith($Cuo, [StringComparison]::OrdinalIgnoreCase) }) {
        throw 'Due Lune is running. Close it, then run this again.'
    }
    $net = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue).Release
    if (-not $net -or $net -lt 528040) {
        throw 'Razor Enhanced needs .NET Framework 4.8. Get it free from dotnet.microsoft.com/download/dotnet-framework/net48, then run this again.'
    }
    foreach ($d in $Root, $Cuo, $Files, $Tmp) { New-Item -ItemType Directory -Force -Path $d | Out-Null }

    Say '[1/4] Finding Ultima Online' White
    $uo = Resolve-UO
    $ver = Get-UOVersion $uo
    Say "      $uo ($ver)" Green

    Say '[2/4] ClassicUO' White
    if (-not (Test-Path -LiteralPath (Join-Path $Cuo 'cuo.dll'))) {
        $z = Join-Path $Tmp 'classicuo.zip'
        Get-File $CuoUrl $z
        Expand-Archive -LiteralPath $z -DestinationPath $Cuo -Force
    }
    if (-not (Test-Path -LiteralPath (Join-Path $Cuo 'ClassicUO.exe'))) { throw 'ClassicUO did not unpack. Your antivirus may have removed it.' }
    Say '      ready' Green

    Say '[3/4] Razor Enhanced' White
    $stamp = Join-Path $Razor '.duelune-ok'
    if (-not (Test-Path -LiteralPath $stamp)) {
        $z = Join-Path $Tmp 'razor.zip'
        Get-File $RazorUrl $z
        if ((Get-FileHash -LiteralPath $z -Algorithm SHA256).Hash -ne $RazorSha) { Remove-Item -LiteralPath $z; throw 'The Razor download was damaged. Run this again.' }
        New-Item -ItemType Directory -Force -Path $Razor | Out-Null
        Expand-Archive -LiteralPath $z -DestinationPath $Razor -Force
        if (-not (Test-Path -LiteralPath (Join-Path $Razor 'RazorEnhanced.exe'))) { throw 'Razor did not unpack. Your antivirus may have removed it.' }
        Write-Utf8 $stamp '1.0.0.15'
    }
    Say '      ready, it opens with the game' Green

    Say '[4/4] Due Lune settings' White
    $map = @()
    foreach ($n in $SkillFiles.Keys) {
        $p = Join-Path $Files $n
        [IO.File]::WriteAllBytes($p, [Convert]::FromBase64String($SkillFiles[$n]))
        $map += "$n=$p"
    }
    $ovr = Join-Path $Files 'overrides.txt'
    Write-Utf8 $ovr (($map -join "`r`n") + "`r`n")

    $sf = Join-Path $Cuo 'settings.json'
    $s = $null
    if (Test-Path -LiteralPath $sf) { try { $s = Get-Content -LiteralPath $sf -Raw -Encoding UTF8 | ConvertFrom-Json } catch { } }
    if (-not $s) { $s = New-Object PSObject }
    $plugins = @($s.plugins | Where-Object { $_ -and $_ -notmatch 'Razor' }) + 'RazorEnhanced/RazorEnhanced.exe'
    $set = [ordered]@{
        ip = $Server; port = $Port; ultimaonlinedirectory = $uo; clientversion = "$ver"
        encryption = 0; plugins = [string[]]$plugins; files_override = $ovr
    }
    foreach ($k in $set.Keys) { $s | Add-Member -NotePropertyName $k -NotePropertyValue $set[$k] -Force }
    Write-Utf8 $sf ($s | ConvertTo-Json -Depth 8)

    Write-Utf8 (Join-Path $Root 'update.ps1') $Updater
    New-Shortcut
    Remove-Item -LiteralPath $Tmp -Recurse -Force -ErrorAction SilentlyContinue
    Say '      ready' Green
    Say ''
    Say 'Done. Open "Due Lune" on your desktop.' Cyan
    Say 'At the login screen, type a new username and password. That makes your account.'
    Say 'Razor opens in its own window next to the game.'
}

function New-Shortcut {
    $sh = New-Object -ComObject WScript.Shell
    $l = $sh.CreateShortcut((Join-Path ([Environment]::GetFolderPath('Desktop')) 'Due Lune.lnk'))
    $l.TargetPath = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
    $l.Arguments = '-NoProfile -ExecutionPolicy Bypass -Command "& (Join-Path $env:LOCALAPPDATA ''Due Lune\update.ps1'')"'
    $l.WorkingDirectory = $Cuo
    $l.IconLocation = (Join-Path $Cuo 'ClassicUO.exe') + ',0'
    $l.Description = 'Play Due Lune'
    $l.Save()
}

if (-not $DLTest) {
    try { Install-DueLune }
    catch {
        Say ''
        Say "Stopped: $($_.Exception.Message)" Red
        Say 'Screenshot this and post it in the Due Lune Discord: discord.gg/Ey3dtA2NGM' Yellow
    }
    Say ''
    Read-Host 'Press Enter to close' | Out-Null
}
