# Test Quiz Endpoint (POST Request)
Write-Host "Testing /quiz endpoint with POST request..." -ForegroundColor Cyan

$url = "https://tds-project-2-o59b.onrender.com/quiz"
$body = @{
    email = "your-email-id@ds.study.iitm.ac.in"
    url = "https://tds-llm-analysis.s-anand.net/demo"
    secret = "my_secret_key"
} | ConvertTo-Json

Write-Host "`nSending POST request to: $url" -ForegroundColor Yellow
Write-Host "Payload: $body`n" -ForegroundColor Gray

try {
    $response = Invoke-RestMethod -Uri $url -Method Post -Body $body -ContentType "application/json" -TimeoutSec 10
    Write-Host "SUCCESS!" -ForegroundColor Green
    Write-Host "Response:" -ForegroundColor Green
    $response | ConvertTo-Json
} catch {
    Write-Host "Request failed: $_" -ForegroundColor Red
    if ($_.Exception.Response) {
        $statusCode = $_.Exception.Response.StatusCode.value__
        Write-Host "Status Code: $statusCode" -ForegroundColor Red
    }
}
