# build.ps1

# --- Configuration ---
$srcFile = ".\src\main.s"

# Use $PWD to dynamically generate the absolute path!
$dh0Path = "$PWD\build\dh0"
$outFile = "$dh0Path\boot.exe"

$winUaePath = "C:\Program Files\WinUAE\winuae64.exe" 

Write-Host "----------------------------------"
Write-Host " Compiling Amiga Assembly..."
Write-Host "----------------------------------"

vasmm68k_mot -m68000 -Fhunkexe -o $outFile $srcFile

# Check if compilation was successful
if ($LASTEXITCODE -eq 0) {
    Write-Host "Build Successful! Launching WinUAE..." -ForegroundColor Green
    
    # Launch WinUAE via command line with the absolute path
    $uaeArgs = @(
        "-s", "use_gui=no",
        "-s", "filesystem2=rw,DH0:Work:$dh0Path,0"
    )
    
    Start-Process -FilePath $winUaePath -ArgumentList $uaeArgs
} else {
    Write-Host "Build Failed. Check your assembly syntax." -ForegroundColor Red
}