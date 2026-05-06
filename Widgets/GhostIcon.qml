import QtQuick

Text {
    property int size: 23
    required property string icon
    property int weight: 900

    font.weight: weight
    font.family: "Font Awesome 7 Free Solid"
    font.pixelSize: this.size
    text: this.icon
}
