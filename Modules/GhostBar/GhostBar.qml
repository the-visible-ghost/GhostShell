import "Modules" as Modules
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs
import qs.Common

PanelWindow {
    id: root

    property alias full: ghostBarFull.data
    property alias left: ghostBarLeft.data
    property alias center: ghostBarCenter.data
    property alias right: ghostBarRight.data
    property int moduleSpacing: 7
    property string position: Settings.barPosition || "top"

    color: "transparent"
    implicitHeight: 55

    anchors {
        top: position === "top"
        left: true
        right: true
        bottom: position === "bottom"
    }

    IpcHandler {
        function toggle_ghost_bar() {
            onPressed:
            {
                root.visible = !root.visible;
            };
        }

        target: "controls"
    }

    RowLayout {
        id: ghostBarFull

        anchors.fill: parent
        anchors.margins: 10
        anchors.bottomMargin: (root.position === "top") ? 2 : 10
        anchors.topMargin: (root.position === "bottom") ? 2 : 10
        spacing: root.moduleSpacing
        data: [
            LayoutSpacer {
            },
            Modules.Workspaces {
            },
            Modules.Network {
            },
            Modules.SystemStats {
            },
            Modules.SystemControls {
            },
            Modules.Datetime {
            }
        ]
    }

    RowLayout {
        id: ghostBarLeft

        anchors.margins: 10
        anchors.bottomMargin: 2
        spacing: root.moduleSpacing

        anchors {
            top: parent.top
            bottom: parent.bottom
            left: parent.left
        }

    }

    RowLayout {
        id: ghostBarCenter

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.margins: 10
        anchors.bottomMargin: 2
        spacing: root.moduleSpacing

        anchors {
            top: parent.top
            bottom: parent.bottom
        }

    }

    RowLayout {
        id: ghostBarRight

        anchors.margins: 10
        anchors.bottomMargin: 2
        spacing: root.moduleSpacing

        anchors {
            top: parent.top
            bottom: parent.bottom
            right: parent.right
        }

    }

}
