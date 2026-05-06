import QtQuick

Row {
    property alias icon: lead.icon
    property alias iconWeight: lead.weight
    property alias text: label.text
    property alias fontWidth: label.font.weight
    property color textColor
    property color iconColor
    property color color
    property int size: 23
    property int sizeDiff: 0

    spacing: 7

    GhostIcon {
        id: lead

        size: parent.size + parent.sizeDiff / 2
        color: parent.iconColor ? parent.iconColor : parent.color
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        id: label

        font.pixelSize: parent.size - parent.sizeDiff / 2
        color: parent.textColor ? parent.textColor : parent.color
        anchors.verticalCenter: parent.verticalCenter
    }

}
