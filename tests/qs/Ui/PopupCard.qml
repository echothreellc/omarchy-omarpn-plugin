import QtQuick

// Render the real menu inline in QtTest, without a compositor or focus grab.
Item {
    property Item anchorItem
    property QtObject bar
    property var owner
    property bool open
    property int contentWidth
    property int contentHeight
    width: contentWidth
    height: contentHeight
    visible: open
    function fittedContentWidth(value) { return value }
    function fittedContentHeight(value) { return value }
}
