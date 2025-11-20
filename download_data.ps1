# PowerShell script to download MovieLens dataset

$dataDir = "D:\College stuffs\luanvan\Streaming_pipeline_movie_data-main\data"
$zipFile = "$dataDir\ml-latest-small.zip"
$extractDir = "$dataDir\ml-latest-small"

Write-Host "Downloading MovieLens dataset..." -ForegroundColor Green
Invoke-WebRequest -Uri "https://files.grouplens.org/datasets/movielens/ml-latest-small.zip" -OutFile $zipFile

Write-Host "Extracting..." -ForegroundColor Green
Expand-Archive -Path $zipFile -DestinationPath $dataDir -Force

Write-Host "Copying files..." -ForegroundColor Green
Copy-Item "$extractDir\movies.csv" -Destination "$dataDir\movies.csv"
Copy-Item "$extractDir\links.csv" -Destination "$dataDir\links.csv"
Copy-Item "$extractDir\tags.csv" -Destination "$dataDir\tags.csv"
Copy-Item "$extractDir\ratings.csv" -Destination "$dataDir\batch_0000.csv"

Write-Host "Cleaning up..." -ForegroundColor Green
Remove-Item $zipFile -Force
Remove-Item $extractDir -Recurse -Force

Write-Host "Dataset downloaded and prepared successfully!" -ForegroundColor Green
Write-Host "Files in data directory:" -ForegroundColor Cyan
Get-ChildItem $dataDir

