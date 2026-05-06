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
    property int _cpuUsage
    property int _memoryUsage
    property int _diskUsage

    radius: Settings.radius
    color: Theme.on_primary_fixed
    Layout.fillHeight: true
    implicitWidth: 15 * size
    border.color: Settings.borderColor
    border.width: Settings.borderWidth
    onVisibleChanged: {
        if (this.visible)
            statsProc.running = true;

    }
    Component.onCompleted: {
        if (this.visible)
            statsProc.running = true;

    }

    Process {
        id: statsProc

        property double _lastCpuUsage
        property double _lastCpuIdle

        function computeMemory(line) {
            var data = line.trim().split(/\s+/);
            root._memoryUsage = Math.round(100 * parseInt(data[2]) / parseInt(data[1]));
        }

        function computeDisk(line) {
            var data = line.trim().split(/\s+/);
            root._diskUsage = parseInt(data[4].replace(/\%/g, ""));
        }

        function computeCpu(line) {
            var data = line.trim().split(/\s+/);
            var idle = parseInt(data[4]) + parseInt(data[5]);
            var total = data.slice(1, 8).reduce((a, b) => {
                return parseInt(a) + parseInt(b);
            }, 0);
            if (this._lastCpuUsage > 0)
                root._cpuUsage = Math.round(100 * (1 - (idle - this._lastCpuIdle) / (total - this._lastCpuUsage)));

            this._lastCpuUsage = total;
            this._lastCpuIdle = idle;
        }

        command: ["bash", "-c", "free | grep Mem && df / | tail -1 && head -1 /proc/stat"]

        stdout: StdioCollector {
            onStreamFinished: {
                var lines = this.text.trim().split(/\n/);
                statsProc.computeMemory(lines[0]);
                statsProc.computeDisk(lines[1]);
                statsProc.computeCpu(lines[2]);
            }
        }

    }

    Timer {
        running: parent.visible
        interval: Settings.statsTimer
        repeat: true
        onTriggered: {
            statsProc.running = true;
        }
    }

    Row {
        id: row

        anchors.centerIn: parent

        GhostLabel {
            icon: "\uf2db"
            text: root._cpuUsage + "%"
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
            icon: "\uf538"
            text: root._memoryUsage + "%"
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
            icon: "\uf0a0"
            text: root._diskUsage + "%"
            size: root.size
            sizeDiff: 1
            iconColor: Theme.primary
            textColor: Theme.primary_fixed
            anchors.verticalCenter: parent.verticalCenter
        }

    }

}
