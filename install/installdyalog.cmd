@REM Download Dyalog APL for Windows
curl https://www.dyalog.com/uploads/php/download.dyalog.com/download.php?file=19.0/windows_64_19.0.50074_unicode.zip -o dyalog.zip

@REM Create directory and extract the archive
mkdir dyalog
tar -xf dyalog.zip -C .\dyalog
dir dyalog
cd dyalog

@REM Install Visual C++ Redistributable
vc_redist.x64.exe /quiet /norestart

@REM Install Dyalog APL
msiexec /i setup_64_unicode.msi /quiet /norestart ACCEPT_LICENSE=YES

@REM Fix dyalogscript.ps1 (remove last 2 lines)
powershell -c "Get-Content 'C:\Program Files\Dyalog\Dyalog APL-64 19.0 Unicode\scriptbin\dyalogscript.ps1' | Select-Object -SkipLast 2 | Set-Content 'C:\Program Files\Dyalog\Dyalog APL-64 19.0 Unicode\scriptbin\dyalogscript2.ps1'"
