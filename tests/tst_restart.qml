import QtQuick
import QtTest
import ".." as Plugin

TestCase {
    name: "Preference"
    QtObject {
        id: host
        property bool sessionLocked: false
        property int barSize: 32
        property color barForeground: "white"
        property string command: ""
        function run(command) { host.command = command }
    }
    Plugin.Widget { id: widget; bar: host }

    function test_save() {
        widget.triggerPress(Qt.RightButton)
        widget.setDefault("tui")
        compare(widget.preferred, "tui")
        compare(host.command, "")
    }

    function test_restore() {
        widget.triggerPress(Qt.LeftButton)
        compare(host.command, "omarchy-launch-tui omarpn-tui")
    }

    function test_invalid() {
        widget.triggerPress(Qt.LeftButton)
        compare(host.command, "omarpn")
    }
}
