$baseUrl = "http://localhost:5112/api"

# 1. Login
$tokenResponse = Invoke-RestMethod -Method Post -Uri "$baseUrl/Auth/login" -ContentType "application/json" -Body '{"username": "admin", "password": "password"}'
$token = $tokenResponse.token
$headers = @{ Authorization = "Bearer $token" }

Write-Host "Login Successful. Token obtained."

# 2. Add Product
$productBody = @{
    name = "LogicTestPen"
    category = "Writing"
    price = 10
    quantity = 100
} | ConvertTo-Json

$product = Invoke-RestMethod -Method Post -Uri "$baseUrl/Products" -Headers $headers -ContentType "application/json" -Body $productBody
$productId = $product.id
Write-Host "Product Created: $($product.name) (ID: $productId)"

# 3. Add Customer (Debtor)
$debtorBody = @{
    name = "LogicTestCustomer"
    phoneNumber = "999"
} | ConvertTo-Json

$debtor = Invoke-RestMethod -Method Post -Uri "$baseUrl/Debts" -Headers $headers -ContentType "application/json" -Body $debtorBody
$debtorId = $debtor.id
Write-Host "Customer Created: $($debtor.name) (ID: $debtorId)"

# 4. Add Debt (Buy 5 Pens)
$debtBody = @{
    productId = $productId
    productName = "LogicTestPen"
    quantity = 5
    amount = 50
    description = "Test purchase"
} | ConvertTo-Json

Invoke-RestMethod -Method Post -Uri "$baseUrl/Debts/$debtorId/add" -Headers $headers -ContentType "application/json" -Body $debtBody
Write-Host "Debt Added."

# 5. Verify Stock
$updatedProduct = Invoke-RestMethod -Method Get -Uri "$baseUrl/Products/$productId" -Headers $headers
Write-Host "Updated Product Stock: $($updatedProduct.quantity)"

if ($updatedProduct.quantity -eq 95) {
    Write-Host "SUCCESS: Stock reduced correctly from 100 to 95." -ForegroundColor Green
} else {
    Write-Host "FAILURE: Stock is $($updatedProduct.quantity), expected 95." -ForegroundColor Red
}

# 6. Verify Debt
$updatedDebtor = Invoke-RestMethod -Method Get -Uri "$baseUrl/Debts/$debtorId" -Headers $headers
Write-Host "Debtor Total Debt: $($updatedDebtor.totalDebt)"

if ($updatedDebtor.totalDebt -eq 50) {
    Write-Host "SUCCESS: Debt recorded correctly as 50." -ForegroundColor Green
} else {
    Write-Host "FAILURE: Debt is $($updatedDebtor.totalDebt), expected 50." -ForegroundColor Red
}
