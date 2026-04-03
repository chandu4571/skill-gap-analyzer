# Test 1: Request without token (should fail)
Write-Host "=== Test 1: Request without token ===" -ForegroundColor Cyan
try {
    $resp = Invoke-WebRequest -Uri "http://localhost:3001/api/analysis/gap" -UseBasicParsing -ErrorAction Stop
} catch {
    $statusCode = $_.Exception.Response.StatusCode.Value__
    Write-Host "Status Code: $statusCode (Expected: 401)" -ForegroundColor Green
}

# Test 2: Create first student user
Write-Host "`n=== Test 2: Create Student User 1 ===" -ForegroundColor Cyan
$body1 = @{
    email = "student1_$(Get-Random)@test.com"
    password = "password123"
    fullName = "Student One"
    userType = "student"
} | ConvertTo-Json

$resp1 = Invoke-WebRequest -Uri "http://localhost:3001/api/auth/signup" -Method POST -ContentType "application/json" -Body $body1 -UseBasicParsing
$data1 = $resp1.Content | ConvertFrom-Json
$token1 = $data1.token
$userId1 = $data1.user.id
Write-Host "User ID: $userId1"
Write-Host "Email: $($data1.user.email)"

# Test 3: Create second student user
Write-Host "`n=== Test 3: Create Student User 2 ===" -ForegroundColor Cyan
$body2 = @{
    email = "student2_$(Get-Random)@test.com"
    password = "password123"
    fullName = "Student Two"
    userType = "student"
} | ConvertTo-Json

$resp2 = Invoke-WebRequest -Uri "http://localhost:3001/api/auth/signup" -Method POST -ContentType "application/json" -Body $body2 -UseBasicParsing
$data2 = $resp2.Content | ConvertFrom-Json
$token2 = $data2.token
$userId2 = $data2.user.id
Write-Host "User ID: $userId2"
Write-Host "Email: $($data2.user.email)"

# Test 4: Submit survey for User 1
Write-Host "`n=== Test 4: Submit Survey for User 1 ===" -ForegroundColor Cyan
$survey1 = @{
    userType = "student"
    skills = @(
        @{skillName="Python"; proficiency=3; importance=4},
        @{skillName="JavaScript"; proficiency=2; importance=3}
    )
    experience = "2 years"
    expectation = "Data Science"
} | ConvertTo-Json

$resp = Invoke-WebRequest -Uri "http://localhost:3001/api/survey/submit" -Method POST -ContentType "application/json" -Headers @{"Authorization"="Bearer $token1"} -Body $survey1 -UseBasicParsing
$surveyResp = $resp.Content | ConvertFrom-Json
Write-Host "Survey submitted for User 1"

# Test 5: Submit survey for User 2
Write-Host "`n=== Test 5: Submit Survey for User 2 ===" -ForegroundColor Cyan
$survey2 = @{
    userType = "student"
    skills = @(
        @{skillName="Java"; proficiency=4; importance=4},
        @{skillName="SQL"; proficiency=3; importance=3}
    )
    experience = "3 years"
    expectation = "Backend Developer"
} | ConvertTo-Json

$resp = Invoke-WebRequest -Uri "http://localhost:3001/api/survey/submit" -Method POST -ContentType "application/json" -Headers @{"Authorization"="Bearer $token2"} -Body $survey2 -UseBasicParsing
$surveyResp = $resp.Content | ConvertFrom-Json
Write-Host "Survey submitted for User 2"

# Test 6: User 1 retrieves their own data
Write-Host "`n=== Test 6: User 1 Fetches Gap Analysis ===" -ForegroundColor Cyan
$resp = Invoke-WebRequest -Uri "http://localhost:3001/api/analysis/gap" -Method GET -Headers @{"Authorization"="Bearer $token1"} -UseBasicParsing
$gapData1 = $resp.Content | ConvertFrom-Json
Write-Host "Student Skills (User 1): $(($gapData1.studentSkills | Get-Member -MemberType NoteProperty | Select -ExpandProperty Name).Count) skills"
Write-Host "Actual skills: $(($gapData1.studentSkills | Get-Member -MemberType NoteProperty).Name -join ', ')"
Write-Host "User surveys: $($gapData1.survey_count.users)"
Write-Host "Filtered by user: $($gapData1.filteredByUser)"

# Test 7: User 2 retrieves their own data
Write-Host "`n=== Test 7: User 2 Fetches Gap Analysis ===" -ForegroundColor Cyan
$resp = Invoke-WebRequest -Uri "http://localhost:3001/api/analysis/gap" -Method GET -Headers @{"Authorization"="Bearer $token2"} -UseBasicParsing
$gapData2 = $resp.Content | ConvertFrom-Json
Write-Host "Student Skills (User 2): $(($gapData2.studentSkills | Get-Member -MemberType NoteProperty | Select -ExpandProperty Name).Count) skills"
Write-Host "Actual skills: $(($gapData2.studentSkills | Get-Member -MemberType NoteProperty).Name -join ', ')"
Write-Host "User surveys: $($gapData2.survey_count.users)"
Write-Host "Filtered by user: $($gapData2.filteredByUser)"

# Test 8: Verify user isolation
Write-Host "`n=== Test 8: Verify User Data Isolation ===" -ForegroundColor Cyan
$user1Skills = ($gapData1.studentSkills | Get-Member -MemberType NoteProperty).Name -join ', '
$user2Skills = ($gapData2.studentSkills | Get-Member -MemberType NoteProperty).Name -join ', '

if ($user1Skills -eq $user2Skills) {
    Write-Host "ERROR: Both users seeing same skills!" -ForegroundColor Red
} else {
    Write-Host "SUCCESS: Each user sees their own skills!" -ForegroundColor Green
    Write-Host "User 1 skills: $user1Skills"
    Write-Host "User 2 skills: $user2Skills"
}

Write-Host "`n=== All Tests Complete ===" -ForegroundColor Cyan
