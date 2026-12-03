$serverRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location -LiteralPath $serverRoot

$paperJar = '.\paper-26.3-273.jar'
if (-not (Test-Path -LiteralPath $paperJar -PathType Leaf)) {
    Write-Error 'paper-26.3-273.jar fehlt. Siehe test-server/README.md.'
    exit 1
}

if (-not (Test-Path -LiteralPath '.\plugins\BlockProtect.jar' -PathType Leaf)) {
    Write-Error 'BlockProtect.jar fehlt. Fuehre gradlew.bat clean build im Projektordner aus.'
    exit 1
}

$eula = Get-Content -LiteralPath '.\eula.txt' -Raw -ErrorAction SilentlyContinue
if ($eula -notmatch '(?m)^eula=true\s*$') {
    Write-Host 'Bitte lies die Minecraft-EULA und setze eula=true in test-server/eula.txt, bevor du den Testserver startest.' -ForegroundColor Yellow
    exit 1
}

& java -Xms1G -Xmx2G -jar $paperJar --nogui

