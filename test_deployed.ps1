Write-Host "Testing deployed endpoint..." -ForegroundColor Yellow
Write-Host ""

$body = @{
    email = "your-email-id@ds.study.iitm.ac.in"
    secret = "my_secret_key"
    url = "https://tds-llm-analysis.s-anand.net/demo"
} | ConvertTo-Json

Write-Host "Sending request to: https://tds-project-2-o59b.onrender.com/quiz"
Write-Host "Payload: $body"
Write-Host ""

try {
    $response = Invoke-RestMethod -Uri "https://tds-project-2-o59b.onrender.com/quiz" -Method POST -Body $body -ContentType "application/json"
    Write-Host "SUCCESS!" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Green
    $response | ConvertTo-Json
} catch {
    Write-Host "ERROR:" -ForegroundColor Red
    Write-Host $_.Exception.Message
}
