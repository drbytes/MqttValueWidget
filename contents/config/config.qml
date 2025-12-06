/*
    SPDX-FileCopyrightText: 2024 DrBytes
    SPDX-License-Identifier: GPL-2.0-or-later
*/

import QtQuick 2.0
import org.kde.plasma.configuration 2.0

ConfigModel {
    ConfigCategory {
        name: i18n("MQTT Settings")
        icon: "network-wireless"
        source: "configGeneral.qml"
    }
}
