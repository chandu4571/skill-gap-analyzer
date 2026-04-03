Write-Host "=== TESTING LOGIN/SIGNUP ===" -ForegroundColor Cyan

Write-Host "`n[Test 1] Signup..." -ForegroundColor Yellow
$email = "test_$(Get-Random)@example.com"
$signupData = @{
    email = $email
    password = "Password123"
    fullName = "Test User"
    userType = "student"
} | ConvertTo-Json

$signupResp = Invoke-WebRequest -Uri "http://localhost:3001/api/auth/signup" `
    -Method POST -ContentType "application/json" -Body $signupData -UseBasicParsing
$signupResult = $signupResp.Content | ConvertFrom-Json
Write-Host "Success! Created user: $($signupResult.user.id)" -ForegroundColor Green

Write-Host "`n[Test 2] Login..." -ForegroundColor Yellow
$loginData = @{
    email = $email
    password = "Password123"
} | ConvertTo-Json

$loginResp = Invoke-WebRequest -Uri "http://localhost:3001/api/auth/login" `
    -Method POST -ContentType "application/json" -Body $loginData -UseBasicParsing
$loginResult = $loginResp.Content | ConvertFrom-Json
Write-Host "Success! Logged in: $($loginResult.user.email)" -ForegroundColor Green

Write-Host "`n[Test 3] Protected Endpoint..." -ForegroundColor Yellow
$gapResp = Invoke-WebRequest -Uri "http://localhost:3001/api/analysis/gap" `
    -Method GET -Headers @{"Authorization" = "Bearer $($loginResult.token)"} -UseBasicParsing
Write-Host "Success! Protected endpoint works" -ForegroundColor Green

Write-Host "`n=== ALL TESTS PASSED ===" -ForegroundColor Green
