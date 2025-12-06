/*
    SPDX-FileCopyrightText: 2024 DrBytes
    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Dialogs
import org.kde.kirigami 2.20 as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    property alias cfg_mqttServer: serverField.text
    property alias cfg_mqttPort: portField.value
    property alias cfg_mqttTopic: topicField.text
    property alias cfg_jsonKey: jsonKeyField.text
    property alias cfg_labelText: labelField.text
    property alias cfg_valueSuffix: suffixField.text
    property alias cfg_mqttUsername: usernameField.text
    property alias cfg_mqttPassword: passwordField.text
    property alias cfg_fontFamily: fontFamilyField.text
    property alias cfg_fontSize: fontSizeField.value
    property alias cfg_fontBold: fontBoldCheck.checked
    property alias cfg_valueFontSize: valueFontSizeField.value
    property alias cfg_valueFontBold: valueFontBoldCheck.checked

    Kirigami.FormLayout {
        TextField {
            id: serverField
            Kirigami.FormData.label: i18n("MQTT Server:")
            placeholderText: "localhost or IP address"
        }

        SpinBox {
            id: portField
            Kirigami.FormData.label: i18n("Port:")
            from: 1
            to: 65535
            value: 1883
        }

        TextField {
            id: topicField
            Kirigami.FormData.label: i18n("Topic:")
            placeholderText: "e.g., sensors/temperature"
        }

        TextField {
            id: jsonKeyField
            Kirigami.FormData.label: i18n("JSON Key:")
            placeholderText: "Leave empty for plain values"
        }

        TextField {
            id: labelField
            Kirigami.FormData.label: i18n("Display Label:")
            placeholderText: "e.g., Temperature:"
        }

        TextField {
            id: suffixField
            Kirigami.FormData.label: i18n("Value Suffix:")
            placeholderText: "e.g., W, °C, %"
        }

        Kirigami.Separator {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Label Font")
        }

        RowLayout {
            Kirigami.FormData.label: i18n("Font Family:")
            TextField {
                id: fontFamilyField
                placeholderText: "Default system font"
                Layout.fillWidth: true
            }
            Button {
                text: i18n("Choose...")
                onClicked: fontDialog.open()
            }
        }

        SpinBox {
            id: fontSizeField
            Kirigami.FormData.label: i18n("Label Size:")
            from: 6
            to: 72
            value: 12
        }

        CheckBox {
            id: fontBoldCheck
            Kirigami.FormData.label: i18n("Label Bold:")
        }

        Kirigami.Separator {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Value Font")
        }

        SpinBox {
            id: valueFontSizeField
            Kirigami.FormData.label: i18n("Value Size:")
            from: 6
            to: 72
            value: 12
        }

        CheckBox {
            id: valueFontBoldCheck
            Kirigami.FormData.label: i18n("Value Bold:")
        }

        Kirigami.Separator {
            Kirigami.FormData.isSection: true
            Kirigami.FormData.label: i18n("Authentication (optional)")
        }

        TextField {
            id: usernameField
            Kirigami.FormData.label: i18n("Username:")
            placeholderText: "Leave empty if not required"
        }

        TextField {
            id: passwordField
            Kirigami.FormData.label: i18n("Password:")
            placeholderText: "Leave empty if not required"
            echoMode: TextInput.Password
        }
    }

    FontDialog {
        id: fontDialog
        onAccepted: {
            fontFamilyField.text = selectedFont.family
        }
    }
}
