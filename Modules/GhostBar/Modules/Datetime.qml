import QtQuick
import QtQuick.Layouts
import qs
import qs.Common
import qs.Widgets

Rectangle {
    id: root

    property int gaps: 3
    property int spacing: 10
    property string time_format: "hh:mm:ss AP"
    property string date_format: "dd/MMM/yyyy"
    property string day_format: "ddd"
    property int size: 17
    property date _sourceDate: new Date()

    radius: Settings.radius
    color: Theme.on_primary_fixed
    Layout.fillHeight: true
    implicitWidth: row.width + this.height
    border.color: Settings.borderColor
    border.width: Settings.borderWidth

    Timer {
        running: parent.visible
        interval: 1000
        repeat: true
        onTriggered: {
            root._sourceDate = new Date();
        }
    }

    Row {
        id: row

        anchors.centerIn: parent

        GhostLabel {
            icon: "\uf784"
            text: Qt.formatDate(root._sourceDate, root.day_format)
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
            icon: "\uf073"
            text: Qt.formatDate(root._sourceDate, root.date_format)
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
            icon: "\uf017"
            text: Qt.formatTime(root._sourceDate, root.time_format)
            width: 7 * size
            size: root.size
            sizeDiff: 1
            iconColor: Theme.primary
            textColor: Theme.primary_fixed
            anchors.verticalCenter: parent.verticalCenter
        }

    }

}
