$API = docker compose run --rm -T terraform output -raw url_host

$productos = @(
    @{ sku = "PAP-001"; nombre = "Cuaderno A4"; stock = 25 },
    @{ sku = "PAP-002"; nombre = "Lapicero azul"; stock = 50 },
    @{ sku = "PAP-003"; nombre = "Papel bond A4"; stock = 0 }
)

foreach ($producto in $productos) {
    Invoke-RestMethod `
        -Method Post `
        -Uri "$API/productos" `
        -ContentType "application/json" `
        -Body ($producto | ConvertTo-Json)
}