# Razer BlackWidow V4 Pro Command Dial → Smart Bulb Control

Control your studio smart bulb brightness using the Command Dial on your Razer BlackWidow V4 Pro keyboard through Home Assistant.

## 🎮 Features

- **Rotate clockwise**: Increase brightness by ~10%
- **Rotate counterclockwise**: Decrease brightness by ~10%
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

### 6. Configure Razer Synapse 4

1. Open Razer Synapse 4
2. Select your BlackWidow V4 Pro keyboard
3. Go to Customize → Command Dial
4. **Clockwise rotation:**
   - Action: Launch Program
   - Program: `C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe`
   - Arguments: `-ExecutionPolicy Bypass -WindowStyle Hidden -File "D:\Documents\BCIT\Side-Projects\Home-assistant\increase_brightness.ps1"`

5. **Counterclockwise rotation:**
   - Action: Launch Program
   - Program: `C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe`
   - Arguments: `-ExecutionPolicy Bypass -WindowStyle Hidden -File "D:\Documents\BCIT\Side-Projects\Home-assistant\decrease_brightness.ps1"`

## 📁 Project Structure

```
.
├── config/                      # Home Assistant data (auto-generated, NOT committed)
├── docker-compose.yml          # Docker setup for Home Assistant
├── increase_brightness.ps1     # Increase brightness script
├── decrease_brightness.ps1     # Decrease brightness script
├── test_brightness.ps1         # Test script
├── .env                        # Your credentials (NOT committed)
├── .env.example                # Template for .env (commit this)
├── .gitignore                  # Git ignore rules
└── README.md                   # This file
```

**Note:** The `config/` folder is automatically created by Home Assistant and contains runtime data (databases, logs, dependencies). It's ignored by git and will be recreated when you run `docker-compose up`.

## 🔒 Security

- The `.env` file contains sensitive credentials and is excluded from version control
- Never commit your `.env` file to GitHub
- Use `.env.example` as a template for others

## 🚀 Usage

Once configured, simply rotate the Command Dial on your keyboard:
- **Clockwise** = Brighter 🔆
- **Counterclockwise** = Dimmer 🔅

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
