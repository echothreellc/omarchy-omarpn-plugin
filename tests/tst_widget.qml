import QtQuick
import QtTest
import ".." as Plugin

TestCase {
    name: "OmaRPNWidget"
    when: windowShown
    width: 360
    height: 320
    visible: true

    QtObject {
        id: host
        property int barSize: 26
        property color barForeground: "white"
        property bool sessionLocked: false
        property string command: ""
        function run(command) { host.command += command }
        function moduleWidgets(id) { return [widget, peer] }
    }

    Plugin.Widget { id: widget; bar: host }
    Plugin.Widget { id: peer; bar: host; visible: false }

    function clickRow(name) {
        const button = findChild(widget, name)
        verify(button !== null, name)
        verify(button.visible)
        mouseClick(button)
    }

    function test_launch() {
        compare(widget.moduleName, "echothreellc.omarpn-launcher")
        compare(widget.implicitWidth, host.barSize)
        compare(widget.implicitHeight, host.barSize)
        compare(widget.preferred, "desktop")
        widget.triggerPress(Qt.MiddleButton)
        compare(host.command, "")
        widget.triggerPress(Qt.LeftButton)
        compare(host.command, "omarpn")
        const commands = {
            tui: "omarchy-launch-tui omarpn-tui",
            cli: "omarchy-launch-tui omarpn-cli",
            desktop: "omarpn"
        }
        for (const client of Object.keys(commands)) {
            host.command = ""
            mouseClick(widget, widget.width / 2, widget.height / 2, Qt.RightButton)
            verify(widget.menuOpen)
            const previous = widget.preferred
            clickRow("launch-" + client)
            compare(host.command, commands[client])
            verify(!widget.menuOpen)
            compare(widget.preferred, previous)

            host.command = ""
            mouseClick(widget, widget.width / 2, widget.height / 2, Qt.RightButton)
            clickRow("default-" + client)
            compare(host.command, "")
            verify(widget.menuOpen)
            compare(widget.preferred, client)
            compare(peer.preferred, client)
            for (const name of Object.keys(commands))
                compare(findChild(widget, "default-" + name).active, name === client)
            mouseClick(widget, widget.width / 2, widget.height / 2, Qt.RightButton)
            verify(!widget.menuOpen)
            widget.triggerPress(Qt.LeftButton)
            compare(host.command, commands[client])
        }
    }

    function test_lock() {
        host.command = ""
        mouseClick(widget, widget.width / 2, widget.height / 2, Qt.RightButton)
        host.sessionLocked = true
        verify(!widget.menuOpen)
        widget.triggerPress(Qt.LeftButton)
        mouseClick(widget, widget.width / 2, widget.height / 2, Qt.RightButton)
        verify(!widget.menuOpen)
        compare(host.command, "")
        host.sessionLocked = false
        widget.bar = null
        widget.triggerPress(Qt.LeftButton)
        compare(host.command, "")
        widget.bar = host
    }
}
