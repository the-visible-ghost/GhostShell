import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs

Rectangle {
    id: root

    property int gaps: 4

    radius: Settings.radius
    color: Theme.on_primary_fixed
    Layout.fillHeight: true
    implicitWidth: row.width + this.height
    border.color: Settings.borderColor
    border.width: Settings.borderWidth

    Row {
        // Repeater {
        //     model: root.topLevels.length
        //     delegate: Rectangle {
        //         required property int index
        //         Text {
        //             anchors.centerIn: parent
        //         }
        //     }
        // }

        id: row

        spacing: parent.gaps
        anchors.centerIn: parent

        Text {
            width: root.width - root.height
            horizontalAlignment: Text.AlignHCenter
            font.bold: !Hyprland.activeToplevel.workspace.active
            text: Hyprland.activeToplevel.workspace.active ? Hyprland.activeToplevel.title : "GhostShell"
            font.pixelSize: 19
            color: Theme.primary_fixed
            elide: Text.ElideRight
        }

    }

}
