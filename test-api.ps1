# API Testing Script for PowerShell
# Copy and paste these commands in PowerShell after starting your server

# ============================================
# 1. TEST: Get All Employees (initially empty)
# ============================================
Write-Host "`n=== Testing GET All Employees ===" -ForegroundColor Green
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method GET | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

# ============================================
# 2. TEST: Add New Employee
# ============================================
Write-Host "`n=== Testing POST - Add Employee 1 ===" -ForegroundColor Green
$employee1 = @{
    name = "John Doe"
    location = "New York"
    position = "Software Developer"
    salary = 75000
} | ConvertTo-Json

$response1 = Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method POST -Body $employee1 -ContentType "application/json"
$newEmployee1 = $response1.Content | ConvertFrom-Json
Write-Host "Employee added with ID: $($newEmployee1.data._id)" -ForegroundColor Yellow
$employeeId1 = $newEmployee1.data._id

# ============================================
# 3. TEST: Add Another Employee
# ============================================
Write-Host "`n=== Testing POST - Add Employee 2 ===" -ForegroundColor Green
$employee2 = @{
    name = "Jane Smith"
    location = "San Francisco"
    position = "Product Manager"
    salary = 90000
} | ConvertTo-Json

$response2 = Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method POST -Body $employee2 -ContentType "application/json"
$newEmployee2 = $response2.Content | ConvertFrom-Json
Write-Host "Employee added with ID: $($newEmployee2.data._id)" -ForegroundColor Yellow
$employeeId2 = $newEmployee2.data._id

# ============================================
# 4. TEST: Get All Employees (should show 2)
# ============================================
Write-Host "`n=== Testing GET All Employees (should show 2) ===" -ForegroundColor Green
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method GET | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

# ============================================
# 5. TEST: Get Single Employee
# ============================================
Write-Host "`n=== Testing GET Single Employee ===" -ForegroundColor Green
Write-Host "Getting employee with ID: $employeeId1" -ForegroundColor Yellow
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist/$employeeId1" -Method GET | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

# ============================================
# 6. TEST: Update Employee
# ============================================
Write-Host "`n=== Testing PUT - Update Employee ===" -ForegroundColor Green
$updatedEmployee = @{
    name = "John Doe"
    location = "Los Angeles"
    position = "Senior Software Developer"
    salary = 95000
} | ConvertTo-Json

Write-Host "Updating employee with ID: $employeeId1" -ForegroundColor Yellow
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist/$employeeId1" -Method PUT -Body $updatedEmployee -ContentType "application/json" | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

# ============================================
# 7. TEST: Verify Update
# ============================================
Write-Host "`n=== Verifying Update ===" -ForegroundColor Green
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist/$employeeId1" -Method GET | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

# ============================================
# 8. TEST: Delete Employee
# ============================================
Write-Host "`n=== Testing DELETE - Remove Employee ===" -ForegroundColor Green
Write-Host "Deleting employee with ID: $employeeId2" -ForegroundColor Yellow
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist/$employeeId2" -Method DELETE | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

# ============================================
# 9. TEST: Get All Employees (should show 1)
# ============================================
Write-Host "`n=== Final Check - GET All Employees (should show 1) ===" -ForegroundColor Green
Invoke-WebRequest -Uri "http://localhost:3000/api/employeelist" -Method GET | Select-Object -Expand Content | ConvertFrom-Json | ConvertTo-Json -Depth 10

Write-Host "`n=== ALL TESTS COMPLETED ===" -ForegroundColor Cyan
Write-Host "✅ If you see data above, your API is working perfectly!" -ForegroundColor Green
