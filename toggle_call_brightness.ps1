# Toggle brightness between 15% (normal) and 75% (video call)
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

# Brightness values in percentages (0-100%)
$normalBrightnessPercent = 15   # Normal working brightness
$callBrightnessPercent = 75     # Video call brightness

# Convert percentages to Home Assistant scale (0-255)
$normalBrightness = [Math]::Round($normalBrightnessPercent * 2.55)
$callBrightness = [Math]::Round($callBrightnessPercent * 2.55)
$threshold = [Math]::Round((($normalBrightnessPercent + $callBrightnessPercent) / 2) * 2.55)  # Midpoint

$headers = @{
    "Authorization" = "Bearer $token"
    "Content-Type" = "application/json"
}

# Get current brightness
$response = Invoke-RestMethod -Uri "$ha_url/api/states/$entity_id" -Headers $headers
$current_brightness = $response.attributes.brightness

# Toggle logic: if closer to normal, switch to call mode, otherwise switch to normal
if ($current_brightness -lt $threshold) {
    $new_brightness = $callBrightness
    $mode = "Call Mode ($callBrightnessPercent%)"
} else {
    $new_brightness = $normalBrightness
    $mode = "Normal Mode ($normalBrightnessPercent%)"
}

# Set new brightness
$body = @{
    entity_id = $entity_id
    brightness = $new_brightness
} | ConvertTo-Json

Invoke-RestMethod -Uri "$ha_url/api/services/light/turn_on" -Method Post -Headers $headers -Body $body

Write-Host "Switched to $mode - Brightness: $new_brightness"
