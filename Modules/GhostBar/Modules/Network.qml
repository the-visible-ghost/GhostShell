import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs
import qs.Widgets

Rectangle {
    id: root

    property int gaps: 3
    property int size: 17
    property string _networkName: "Not Connected"
    property int _networkStrength: 0

    function getIcon() {
        //if (_networkStrength >= 4)
        return "\uf1eb";
    }

    radius: Settings.radius
    color: Theme.on_primary_fixed
    Layout.fillHeight: true
    implicitWidth: row.width + this.height
    border.color: Settings.borderColor
    border.width: Settings.borderWidth

    Process {
        id: wifiProc

        running: true
        command: ["bash", "-c", "nmcli -g IN-USE,SSID,BARS d wifi list --rescan no | grep \\*:"]

        stdout: StdioCollector {
            onStreamFinished: {
                var data = this.text.trim().split(/:/g);
                if (data.length === 3) {
                    root._networkName = data[1];
                    root._networkStrength = data[2].length;
                }
            }
        }

    }

    Timer {
        running: parent.visible
        repeat: true
        interval: 2000
        onTriggered: {
            wifiProc.running = true;
        }
    }

    Row {
        id: row

        spacing: parent.gaps
        anchors.centerIn: parent

        GhostLabel {
            icon: root.getIcon()
            text: root._networkName
            size: root.size
            sizeDiff: 1
            iconColor: Theme.primary
            textColor: Theme.primary_fixed
            anchors.verticalCenter: parent.verticalCenter
        }

    }

}
