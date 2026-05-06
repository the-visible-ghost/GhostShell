import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs
import qs.Common
import qs.Widgets

Rectangle {
    id: root

    property int gaps: 3
    property int spacing: 10
    property int size: 17
    property int _brightness
    property int _volume
    property bool _isMuted
    property int _battery
    property bool _isACPluggedIn

    radius: Settings.radius
    color: Theme.on_primary_fixed
    Layout.fillHeight: true
    implicitWidth: row.width + this.height
    border.color: Settings.borderColor
    border.width: Settings.borderWidth
    onVisibleChanged: {
        if (this.visible) {
            volProc.running = true;
            brightnessProc.running = true;
        }
    }
    Component.onCompleted: {
        if (this.visible) {
            volProc.running = true;
            brightnessProc.running = true;
        }
    }

    IpcHandler {
        function change() {
            onPressed:
            volProc.running = true;
        }

        target: "volume"
    }

    IpcHandler {
        function change() {
            onPressed:
            brightnessProc.running = true;
        }

        target: "brightness"
    }

    Process {
        id: volProc

        command: ["bash", "-c", "wpctl get-volume @DEFAULT_SINK@ | awk '{ printf \"%.0f%% %s\\n\", $2*100, $3 }'"]

        stdout: StdioCollector {
            onStreamFinished: {
                root._volume = parseInt(this.text.trim().split(" ")[0]);
                root._isMuted = this.text.trim().includes("MUTED");
            }
        }

    }

    Process {
        id: brightnessProc

        command: ["bash", "-c", "brightnessctl get | awk -v max=$(brightnessctl max) '{printf \"%.0f\\n\", $1/max*100}'"]

        stdout: StdioCollector {
            onStreamFinished: root._brightness = this.text.trim()
        }

    }

    Process {
        id: batProc

        command: ["bash", "-c", "cat /sys/class/power_supply/BAT0/capacity && cat /sys/class/power_supply/AC/online"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                let text = this.text.trim();
                root._battery = parseInt(text.split("\n")[0]);
                root._isACPluggedIn = text.split("\n")[1] === "1";
            }
        }

    }

    Timer {
        running: true
        interval: 2000
        repeat: true
        onTriggered: {
            batProc.running = true;
        }
    }

    Row {
        id: row

        anchors.centerIn: parent

        GhostLabel {
            icon: "\uf0eb"
            text: root._brightness + "%"
            size: root.size
            sizeDiff: 1
            iconColor: Theme.primary
            textColor: Theme.primary_fixed
            anchors.verticalCenter: parent.verticalCenter
        }

        DotSeparator {
            color: Theme.primary
            size: root.size - 8
            anchors.verticalCenter: parent.verticalCenter
            padding: root.spacing
        }

        GhostLabel {
            icon: root._isMuted ? "\uf6a9" : "\uf028"
            text: root._volume + "%"
            size: root.size
            sizeDiff: 1
            iconColor: Theme.primary
            textColor: Theme.primary_fixed
            anchors.verticalCenter: parent.verticalCenter
        }

        DotSeparator {
            color: Theme.primary
            size: root.size - 8
            anchors.verticalCenter: parent.verticalCenter
            padding: root.spacing
        }

        GhostLabel {
            icon: root._isACPluggedIn ? "\ue55b" : ((root._battery <= 20) ? "\uf244" : ((root._battery <= 40) ? "\uf243" : ((root._battery <= 60) ? "\uf242" : ((root._battery <= 80) ? "\uf241" : "\uf240"))))
            text: root._battery + "%"
            size: root.size
            sizeDiff: 1
            iconColor: Theme.primary
            textColor: Theme.primary_fixed
            anchors.verticalCenter: parent.verticalCenter
        }

    }

}
