import QtQuick
import QtQuick.Layouts
import Quickshell.Hyprland
import qs

Rectangle {
    id: workspacesModule

    property int num: 10
    property int gaps: 4

    radius: Settings.radius
    color: Theme.on_primary_fixed
    Layout.fillHeight: true
    implicitWidth: row.width + this.height / 2
    border.color: Settings.borderColor
    border.width: Settings.borderWidth

    Row {
        id: row

        spacing: parent.gaps
        anchors.centerIn: parent

        Repeater {
            model: workspacesModule.num

            delegate: Rectangle {
                required property int index
                property int workspaceId: index + 1
                property var ws: Hyprland.workspaces.values.find((w) => {
                    return w.id === workspaceId;
                })
                property bool isActive: Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id == workspaceId : false

                radius: Settings.radius
                implicitWidth: 23
                implicitHeight: 23
                anchors.verticalCenter: parent.verticalCenter
                color: isActive ? Theme.primary : (ws ? Theme.primary_container : Theme.on_primary_fixed)

                Text {
                    anchors.centerIn: parent
                    text: parent.workspaceId
                    font.bold: parent.isActive
                    color: parent.isActive ? Theme.on_primary : (parent.ws ? Theme.on_primary_container : Theme.primary_fixed)
                }

            }

        }

    }

}
