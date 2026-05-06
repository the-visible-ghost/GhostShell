import QtQuick
import Quickshell
import qs
pragma Singleton

Singleton {
    id: root

    readonly property int radius: 1000
    readonly property int statsTimer: 2000
    readonly property string barPosition: "top"
    readonly property double borderWidth: 1
    readonly property color borderColor: Theme.on_primary
}
