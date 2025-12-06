/*
    SPDX-FileCopyrightText: 2024 DrBytes
    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick 2.15
import QtQuick.Layouts 1.15
import org.kde.plasma.plasmoid
import org.kde.plasma.core as PlasmaCore
import org.kde.plasma.components 3.0 as PlasmaComponents
import org.kde.kirigami 2.20 as Kirigami
import org.kde.plasma.plasma5support as Plasma5Support

PlasmoidItem {
    id: root

    property string currentValue: "---"
    property bool connected: false
    property string errorMessage: ""

    preferredRepresentation: compactRepresentation

    Plasma5Support.DataSource {
        id: executable
        engine: "executable"
        connectedSources: []

        onNewData: function(source, data) {
            var stdout = data["stdout"].trim()
            var stderr = data["stderr"].trim()
            var exitCode = data["exit code"]

            if (stdout) {
                parseMessage(stdout)
            }
            if (stderr) {
                root.errorMessage = stderr
            }

            // Disconnect and reconnect to keep listening
            disconnectSource(source)
        }
    }

    Timer {
        id: mqttTimer
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            fetchMqttValue()
        }
    }

    function fetchMqttValue() {
        var server = Plasmoid.configuration.mqttServer || "localhost"
        var port = Plasmoid.configuration.mqttPort || 1883
        var topic = Plasmoid.configuration.mqttTopic || "test/topic"
        var username = Plasmoid.configuration.mqttUsername || ""
        var password = Plasmoid.configuration.mqttPassword || ""

        var cmd = "timeout 2 mosquitto_sub -h " + server + " -p " + port + " -t '" + topic + "' -C 1"

        if (username !== "") {
            cmd += " -u '" + username + "'"
        }
        if (password !== "") {
            cmd += " -P '" + password + "'"
        }

        executable.connectSource(cmd)
    }

    function parseMessage(message) {
        var jsonKey = Plasmoid.configuration.jsonKey || ""

        // If no JSON key specified, display raw message
        if (jsonKey.trim() === "") {
            root.currentValue = message
            root.connected = true
            root.errorMessage = ""
            return
        }

        // Try to parse as JSON and extract key
        try {
            var json = JSON.parse(message)
            var keys = jsonKey.split(".")
            var value = json

            for (var i = 0; i < keys.length; i++) {
                if (value !== undefined && value !== null) {
                    value = value[keys[i]]
                } else {
                    break
                }
            }

            if (value !== undefined && value !== null) {
                root.currentValue = String(value)
                root.connected = true
                root.errorMessage = ""
            } else {
                root.currentValue = "Key not found"
                root.connected = false
            }
        } catch (e) {
            // If not JSON, just display the raw message
            root.currentValue = message
            root.connected = true
            root.errorMessage = ""
        }
    }

    // Font properties with defaults
    property string fontFamily: Plasmoid.configuration.fontFamily || Kirigami.Theme.defaultFont.family
    property int labelFontSize: Plasmoid.configuration.fontSize || 12
    property bool labelFontBold: Plasmoid.configuration.fontBold || false
    property int valueFontSize: Plasmoid.configuration.valueFontSize || 12
    property bool valueFontBold: Plasmoid.configuration.valueFontBold || false
    property string valueSuffix: Plasmoid.configuration.valueSuffix || ""

    compactRepresentation: RowLayout {
        id: compactRow
        spacing: Kirigami.Units.smallSpacing

        PlasmaComponents.Label {
            id: labelText
            text: Plasmoid.configuration.labelText || ""
            visible: text !== ""
            font.family: root.fontFamily
            font.pointSize: root.labelFontSize
            font.bold: root.labelFontBold
        }

        PlasmaComponents.Label {
            id: valueText
            text: root.currentValue + root.valueSuffix
            font.family: root.fontFamily
            font.pointSize: root.valueFontSize
            font.bold: root.valueFontBold
            color: root.connected ? Kirigami.Theme.textColor : Kirigami.Theme.negativeTextColor
        }
    }

    fullRepresentation: ColumnLayout {
        id: fullColumn
        spacing: Kirigami.Units.largeSpacing
        Layout.preferredWidth: Kirigami.Units.gridUnit * 15
        Layout.preferredHeight: Kirigami.Units.gridUnit * 8

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            text: Plasmoid.configuration.labelText || ""
            visible: text !== ""
            font.family: root.fontFamily
            font.pointSize: root.labelFontSize * 1.2
            font.bold: root.labelFontBold
        }

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            text: root.currentValue + root.valueSuffix
            font.family: root.fontFamily
            font.pointSize: root.valueFontSize * 1.5
            font.bold: root.valueFontBold
            color: root.connected ? Kirigami.Theme.textColor : Kirigami.Theme.negativeTextColor
        }

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            visible: root.errorMessage !== ""
            text: root.errorMessage
            color: Kirigami.Theme.negativeTextColor
            font.pointSize: Kirigami.Theme.defaultFont.pointSize * 0.8
            wrapMode: Text.WordWrap
        }

        Item { Layout.fillHeight: true }

        PlasmaComponents.Label {
            Layout.alignment: Qt.AlignHCenter
            text: "Topic: " + (Plasmoid.configuration.mqttTopic || "not set")
            font.pointSize: Kirigami.Theme.defaultFont.pointSize * 0.8
            opacity: 0.7
        }
    }

    Component.onCompleted: {
        fetchMqttValue()
    }
}
