# MQTT Value Monitor

A KDE Plasma 6 widget that displays values from MQTT topics on your panel.

![Plasma 6](https://img.shields.io/badge/Plasma-6.0+-blue)
![License](https://img.shields.io/badge/License-GPL--2.0+-green)

## Features

- Subscribe to any MQTT topic
- Parse JSON payloads with dot notation (e.g., `data.temperature`)
- Display plain text/numeric values directly
- Configurable label and suffix (e.g., `Temperature: 23.5 °C`)
- Custom font family, size, and bold settings
- Optional MQTT authentication (username/password)

## Requirements

- KDE Plasma 6.0+
- `mosquitto` (mosquitto-clients package)

## Installation

### Manual Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/yourusername/MqttValueWidget.git
   ```

2. Copy to your local Plasma widgets directory:
   ```bash
   cp -r MqttValueWidget ~/.local/share/plasma/plasmoids/org.kde.plasma.mqttvaluemonitor
   ```

3. Rebuild the KDE cache:
   ```bash
   kbuildsycoca6
   ```

4. Right-click on your panel → Add Widgets → Search for "MQTT Value Monitor"

### Dependencies

Install mosquitto-clients for your distribution:

- **Arch Linux**: `pacman -S mosquitto`
- **Ubuntu/Debian**: `apt install mosquitto-clients`
- **Fedora**: `dnf install mosquitto`

## Configuration

Right-click on the widget → Configure:

| Setting | Description |
|---------|-------------|
| MQTT Server | Hostname or IP address of your MQTT broker |
| Port | MQTT broker port (default: 1883) |
| Topic | MQTT topic to subscribe to |
| JSON Key | Key to extract from JSON payload (leave empty for plain values) |
| Display Label | Text shown before the value (optional) |
| Value Suffix | Text appended after the value, e.g., ` W`, `°C`, `%` |
| Font Family | Custom font for the display |
| Label/Value Size | Font size in points |
| Label/Value Bold | Bold text option |
| Username/Password | MQTT authentication (optional) |

### Examples

#### Plain Values (no JSON parsing)

If your MQTT topic publishes plain values like:
```
1036
```

Simply leave the **JSON Key** field empty. The widget will display the raw value directly.

Example configuration:
- Topic: `BMSY/LoadInWatts`
- JSON Key: *(leave empty)*
- Suffix: ` W`
- Result: `1036 W`

#### JSON Parsing

For a JSON payload like:
```json
{"Voltage": 46.67, "SOC": 12.8, "data": {"temp": 23.5}}
```

Use the **JSON Key** field to extract specific values:

| JSON Key | Result |
|----------|--------|
| `Voltage` | `46.67` |
| `SOC` | `12.8` |
| `data.temp` | `23.5` |

Example configuration:
- Topic: `BMSY/SmartShunt`
- JSON Key: `SOC`
- Suffix: `%`
- Result: `12.8%`

## License

GPL-2.0-or-later

## Author

Yves Vanlerberghe <yves@infothek.be>
