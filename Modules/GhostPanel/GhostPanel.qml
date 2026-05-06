import QtQuick
import Quickshell
import qs

PanelWindow {
    id: root

    implicitWidth: 400
    color: "transparent"
    visible: true

    anchors {
        top: true
        right: true
        bottom: true
    }

    Rectangle {
        anchors.fill: parent
        anchors.margins: 10
        radius: (Settings.radius >= 20) ? 20 : Settings.radius
        color: Theme.on_primary_fixed
        border.width: Settings.borderWidth
        border.color: Settings.borderColor
    }

}
