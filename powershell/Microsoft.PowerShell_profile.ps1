function prj { cd C:\Users\hyeonyeong\Desktop\prj }

function idea {
    & "C:\Program Files\JetBrains\IntelliJ IDEA 2025.2\bin\idea64.exe" $args
}

function cohenote { cd "C:\Users\hyeonyeong\Documents\cohe" }

function publish-notes {
    $sitePath = "C:\Users\hyeonyeong\Documents\cohe-site"
    $vaultPath = "C:\Users\hyeonyeong\Documents\cohe\기술노트"
    robocopy $vaultPath "$sitePath\content" /MIR /XD .obsidian /XF .DS_Store | Out-Null
    Set-Location $sitePath
    git add -A
    $msg = "Update: $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
    git commit -m $msg
    git push origin main
    Write-Host "배포 완료: $msg"
}


  chcp 65001 | Out-Null                                                                                                                                                             
  [Console]::OutputEncoding = [System.Text.Encoding]::UTF8                                                                                                                 


# starship prompt
if (-not (Get-Command starship -ErrorAction SilentlyContinue)) {
    $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
}
Invoke-Expression (&starship init powershell | Out-String)
