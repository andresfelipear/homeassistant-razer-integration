# Test script to increase brightness of your studio light
# Reads configuration from .env file

# Load environment variables from .env file
$envFile = Join-Path $PSScriptRoot ".env"
if (Test-Path $envFile) {
    Get-Content $envFile | ForEach-Object {
        if ($_ -match '^\s*([^#][^=]*)\s*=\s*(.*)$') {
            $name = $matches[1].Trim()
            $value = $matches[2].Trim()
            Set-Variable -Name $name -Value $value -Scope Script
        }
    }
} else {
    Write-Error ".env file not found! Please create one based on .env.example"
    exit 1
}

$token = $HA_TOKEN
$entity_id = $LIGHT_ENTITY_ID
$ha_url = $HA_URL

# Get current brightness
$headers = @{
    "Authorization" = "Bearer $token"
    "Content-Type" = "application/json"
}

$response = Invoke-RestMethod -Uri "$ha_url/api/states/$entity_id" -Headers $headers
$current_brightness = $response.attributes.brightness

Write-Host "Current brightness: $current_brightness"

# Increase brightness by 25 (max is 255)
$new_brightness = [Math]::Min($current_brightness + 25, 255)

# Set new brightness
$body = @{
    entity_id = $entity_id
    brightness = $new_brightness
} | ConvertTo-Json

Invoke-RestMethod -Uri "$ha_url/api/services/light/turn_on" -Method Post -Headers $headers -Body $body

Write-Host "New brightness: $new_brightness"
