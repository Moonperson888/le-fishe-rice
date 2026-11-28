$host.UI.RawUI.WindowTitle = "le fishe"
Clear-Host

function prompt {
    $currentPath = $PWD.Path.TrimEnd('\', '/')
    $homePath = $HOME.TrimEnd('\', '/')

    if ($currentPath -ieq $homePath) {
        $folder = '~'
    } else {
        $folder = Split-Path -Path $PWD.Path -Leaf
        if (-not $folder) { $folder = $PWD.Path }
    }

    $esc = [char]27
    "$esc[38;2;255;255;255m$esc[38;2;190;190;190m 🗁  $folder ❮$esc[0m "
}

function shutdown {
    Write-Host " [Warning: le fishe will shutdown your system] " -ForegroundColor DarkRed -BackgroundColor Black
    Write-Host -NoNewline " >> Are you sure you want to shut down this system? (y/n): "
    $choice = Read-Host
    if ($choice -eq "y") {
        Write-Host " >> Powering down your system..." -ForegroundColor Green
        Stop-Computer -Force
    } else {
        Write-Host " >> Shutdown cancelled" -ForegroundColor Green
    }
}
function reboot {
    Write-Host " [Warning: le fishe will reboot your system] " -ForegroundColor DarkRed -BackgroundColor Black
    Write-Host -NoNewline " >> Are you sure you want to reboot the system? (y/n): " -ForegroundColor Gray -BackgroundColor Black
    $choice = Read-Host
    if ($choice -eq "y") {
        Write-Host " >> Rebooting your system..." -ForegroundColor Green
        Restart-Computer -Force
    } else {
        Write-Host " >> Restart cancelled" -ForegroundColor Green
    }
}
function btop {
    btop4win $args
}
function weather { curl.exe wttr.in
$args 
}
function ls { 
    eza --icons=always --git --group-directories-first $args 
}
