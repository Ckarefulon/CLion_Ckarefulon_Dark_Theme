Add-Type -AssemblyName System.IO.Compression.FileSystem

Remove-Item -Recurse -Force build_manual -ErrorAction SilentlyContinue
Remove-Item -Force Ckarefulon_Dark_Theme-2.7.0.zip -ErrorAction SilentlyContinue

New-Item -ItemType Directory -Force build_manual | Out-Null

$jarPath = "build_manual\Ckarefulon_Dark_Theme.jar"
$zipPath = "Ckarefulon_Dark_Theme-2.7.0.zip"

$jar = [System.IO.Compression.ZipFile]::Open($jarPath, "Create")
$resourceRoot = (Resolve-Path "src\main\resources").Path
$files = Get-ChildItem "src\main\resources" -Recurse -File
foreach ($file in $files) {
    $relative = $file.FullName.Substring($resourceRoot.Length + 1)
    $entryName = $relative -replace "\\", "/"
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($jar, $file.FullName, $entryName) | Out-Null
}
$jar.Dispose()

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, "Create")
[System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
    $zip,
    (Resolve-Path $jarPath).Path,
    "Ckarefulon_Dark_Theme/lib/Ckarefulon_Dark_Theme.jar"
) | Out-Null
$zip.Dispose()
