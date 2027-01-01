import QtQuick
Item {
    signal clicked()
    MouseArea { anchors.fill: parent; onClicked: parent.clicked() }
    property string text
    property real fontSize
    property real verticalPadding
    property bool bordered
    property bool active
    property color foreground
    implicitHeight: 32
}
