# Razer BlackWidow V4 Pro Command Dial → Smart Bulb Control

Control your studio smart bulb brightness using the Command Dial on your Razer BlackWidow V4 Pro keyboard through Home Assistant.

## 🎮 Features

- **Command Dial - Rotate clockwise**: Increase brightness by ~10%
- **Command Dial - Rotate counterclockwise**: Decrease brightness by ~10%
- **M2 Key (or any key) - Toggle**: Quick switch between 15% (normal) and 75% (video call)
- Seamless integration with Home Assistant
- Works with Hubspace smart bulbs (and other HA-supported bulbs)

## 🛠️ Setup

### Prerequisites

- Razer BlackWidow V4 Pro keyboard
- Razer Synapse 4
- Docker Desktop (for Home Assistant)
- Hubspace smart bulbs (or any Home Assistant compatible bulbs)

### 1. Clone and Initial Setup

```bash
git clone <your-repo-url>
cd Home-assistant
```

The `config/` folder will be automatically created by Home Assistant on first run.

### 2. Start Home Assistant

```bash
docker-compose up -d
```

Access Home Assistant at: http://localhost:8123

### 3. Configure Home Assistant

1. Complete the initial Home Assistant setup
2. Install HACS (Home Assistant Community Store):
   ```bash
   docker exec homeassistant bash -c "wget -O /tmp/hacs.sh https://get.hacs.xyz && chmod +x /tmp/hacs.sh && /tmp/hacs.sh"
   docker restart homeassistant
   ```
3. Configure HACS in Home Assistant (Settings → Devices & Services → Add Integration → HACS)
4. Install Hubspace integration via HACS:
   - HACS → Integrations → Custom repositories
   - Add: `https://github.com/jdeath/Hubspace-Homeassistant`
   - Download the Hubspace integration
   - Restart Home Assistant
5. Add Hubspace integration (Settings → Devices & Services → Add Integration → Hubspace)
6. Log in with your Hubspace credentials

### 4. Create Configuration File

Create a `.env` file in the project root (use `.env.example` as a template):

```env
HA_TOKEN=your_long_lived_access_token
LIGHT_ENTITY_ID=light.your_light_entity_id
HA_URL=http://localhost:8123
```

**Getting your values:**
- **HA_TOKEN**: Home Assistant Profile → Long-Lived Access Tokens → Create Token
- **LIGHT_ENTITY_ID**: Settings → Devices & Services → Hubspace → Your Light → Copy Entity ID

### 5. Test the Scripts

```powershell
# Test increasing brightness
.\test_brightness.ps1

# Test with actual scripts
.\increase_brightness.ps1
.\decrease_brightness.ps1
```

### 6. Install and Configure AutoHotkey

1. **Download and Install AutoHotkey v2:** https://www.autohotkey.com/
2. **Run the script:** Double-click `brightness_control.ahk` in the project folder
3. You should see a green "H" icon in your system tray
4. **Make it run on startup (optional):**
   - Press `Win + R`, type `shell:startup`, press Enter
   - Create a shortcut to `brightness_control.ahk` in that folder

### 7. Configure Razer Synapse 4

1. Open Razer Synapse 4
2. Select your BlackWidow V4 Pro keyboard
3. Go to Customize → Command Dial
4. **Clockwise rotation:**
   - Action: **Keyboard Function**
   - Function: `F13` (or any unused F-key)
   - Include Modifier(s): ✅ Enabled
   - Check: **CTRL** and **ALT**
   - Click **SAVE**

5. **Counterclockwise rotation:**
   - Action: **Keyboard Function**
   - Function: `F14` (or any unused F-key)
   - Include Modifier(s): ✅ Enabled
   - Check: **CTRL** and **ALT**
   - Click **SAVE**

**Note:** If you use different keys (e.g., F11/F12), update the hotkeys in `brightness_control.ahk` accordingly.

### 8. Configure M2 Key for Video Call Toggle (Optional)

If you want a quick toggle between normal (15%) and call brightness (75%):

1. In Razer Synapse 4, go to **Customize**
2. Select the **M2** key (or any key you prefer)
3. Select **LAUNCH** → **Program**
4. Click the folder icon and browse to: `toggle_call_brightness.bat`
5. Click **SAVE**

Now pressing M2 will instantly switch between normal and call lighting!

## 📁 Project Structure

```
.
├── config/                      # Home Assistant data (auto-generated, NOT committed)
├── docker-compose.yml          # Docker setup for Home Assistant
├── brightness_control.ahk      # AutoHotkey script (intercepts keyboard shortcuts)
├── increase_brightness.ps1     # Increase brightness script
├── decrease_brightness.ps1     # Decrease brightness script
├── toggle_call_brightness.ps1  # Toggle between 15% and 75% (for video calls)
├── toggle_call_brightness.bat  # Batch wrapper for Synapse (launches the .ps1)
├── test_brightness.ps1         # Test script
├── .env                        # Your credentials (NOT committed)
├── .env.example                # Template for .env (commit this)
├── .gitignore                  # Git ignore rules
└── README.md                   # This file
```

**Important:** All PowerShell scripts and the AutoHotkey script must remain in the same directory. The scripts use relative paths to find each other.

**Note:** The `config/` folder is automatically created by Home Assistant and contains runtime data (databases, logs, dependencies). It's ignored by git and will be recreated when you run `docker-compose up`.

## 🔒 Security

- The `.env` file contains sensitive credentials and is excluded from version control
- Never commit your `.env` file to GitHub
- Use `.env.example` as a template for others

## 🚀 Usage

Once configured:
- **Command Dial Clockwise** = Brighter 🔆
- **Command Dial Counterclockwise** = Dimmer 🔅
- **M2 Key** = Toggle between normal (15%) and call mode (75%) 📹

### Customize Brightness Levels

You can edit the brightness levels in `toggle_call_brightness.ps1`:
```powershell
$normalBrightnessPercent = 15   # Normal working brightness (0-100%)
$callBrightnessPercent = 75     # Video call brightness (0-100%)
```

Just use percentages - the script automatically converts them to Home Assistant's 0-255 scale!

## 🐛 Troubleshooting

**Scripts not working?**
- Ensure Home Assistant is running: `docker ps`
- Check `.env` file exists and has correct values
- Test API access: `.\test_brightness.ps1`
- Check Home Assistant logs: `docker logs homeassistant`

**Synapse not triggering scripts?**
- Use full absolute paths in Synapse
- Add `-WindowStyle Hidden` to arguments to hide PowerShell window
- Check Windows execution policy: `Get-ExecutionPolicy`

## 📝 License

MIT

## 🙏 Credits

- [Home Assistant](https://www.home-assistant.io/)
- [HACS](https://hacs.xyz/)
- [Hubspace Integration](https://github.com/jdeath/Hubspace-Homeassistant)
