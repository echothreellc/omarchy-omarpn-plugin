pragma ComponentBehavior: Bound
import QtCore
import QtQuick
import QtQuick.Shapes
import qs.Ui
import qs.Commons as Commons

Item {
    id: root

    property var bar: null
    property string moduleName: "echothreellc.omarpn-launcher"
    property var settings: ({})
    property int heldButtons: Qt.NoButton
    readonly property int size: bar && bar.barSize > 0 ? bar.barSize : 32

    implicitWidth: size
    implicitHeight: size
    Accessible.role: Accessible.Button
    Accessible.name: "OmaRPN"
    Accessible.onPressAction: triggerPress(Qt.LeftButton)

    property bool menuOpen: false
    readonly property bool available: !!bar && !bar.sessionLocked
    readonly property string preferred: preferences.preferred === "cli" || preferences.preferred === "tui"
                                        ? preferences.preferred : "desktop"
    onAvailableChanged: if (!available) close()

    Commons.Translations {
        id: strings
        directory: Qt.resolvedUrl("i18n")
    }

    Settings {
        id: preferences
        location: StandardPaths.writableLocation(StandardPaths.GenericConfigLocation)
                  + "/echothreellc.omarpn-launcher.ini"
        property string preferred: "desktop"
    }

    function close() {
        menuOpen = false
    }

    // The bar distinguishes clicks from drags before dispatching a press.
    function triggerPress(button) {
        if (!available) return
        if (button === Qt.RightButton) {
            if (menuOpen) close()
            else menuOpen = true
        } else if (button === Qt.LeftButton) {
            close()
            launch(preferred)
        }
    }

    function launch(client) {
        if (!available) return
        switch (client) {
        case "desktop": bar.run("omarpn"); break
        case "tui": bar.run("omarchy-launch-tui omarpn-tui"); break
        case "cli": bar.run("omarchy-launch-tui omarpn-cli"); break
        }
    }

    function setDefault(client) {
        if (!available || !menuOpen || preferred === client) return
        preferences.setValue("preferred", client)
        preferences.sync()
        refreshPreference()
        if (typeof bar.moduleWidgets === "function") {
            for (const peer of bar.moduleWidgets(moduleName)) {
                if (peer && peer !== root && typeof peer.refreshPreference === "function")
                    peer.refreshPreference()
            }
        }
    }

    function refreshPreference() {
        preferences.preferred = preferences.value("preferred", "desktop")
    }

    // Center the ink independently of the full-size click target.
    Shape {
        width: 24
        height: 24
        x: (root.width - width) / 2
        y: (root.height - height) / 2
        scale: Math.min(root.width, root.height) / 48
        opacity: (root.heldButtons & Qt.LeftButton) ? 0.6 : 1
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeColor: root.bar ? root.bar.barForeground : "white"
            strokeWidth: 3.2
            capStyle: ShapePath.RoundCap
            joinStyle: ShapePath.RoundJoin
            fillColor: "transparent"
            PathSvg { path: "M3 2H21 M3 8H21 M21 14Q21 18 17 18H3 M7 14L3 18L7 22" }
        }
    }

    // The bar intercepts left clicks for dragging. Other buttons pass through.
    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: root.triggerPress(Qt.RightButton)
    }

    PopupCard {
        anchorItem: root
        owner: root
        bar: root.bar
        open: root.menuOpen && root.available
        contentWidth: fittedContentWidth(Commons.Style.space(324))
        contentHeight: fittedContentHeight(menu.implicitHeight)

        Column {
            id: menu
            width: parent.width
            spacing: Commons.Style.space(12)

            Text {
                text: "OmaRPN"
                textFormat: Text.PlainText
                font.family: Commons.Style.font.family
                font.pixelSize: Commons.Style.font.subtitle
                font.bold: true
                color: Commons.Color.popups.text
            }

            ClientSection { defaults: false }
            PanelSeparator { foreground: Commons.Color.popups.text }
            ClientSection { defaults: true }
        }
    }

    component ClientSection: Column {
        id: section
        required property bool defaults
        width: parent.width
        spacing: Commons.Style.space(8)

        PanelSectionHeader {
            text: strings.t(section.defaults ? "default" : "launch")
            foreground: Commons.Color.popups.text
        }

        Row {
            id: buttons
            width: parent.width
            spacing: Commons.Style.space(6)

            Repeater {
                model: ["desktop", "tui", "cli"]

                Button {
                    id: choice
                    required property string modelData
                    readonly property string label: modelData === "desktop" ? strings.t("desktop") : modelData.toUpperCase()
                    objectName: (section.defaults ? "default-" : "launch-") + modelData
                    width: (buttons.width - 2 * buttons.spacing) / 3
                    foreground: Commons.Color.popups.text
                    fontSize: Commons.Style.font.bodySmall
                    verticalPadding: Commons.Style.spacing.controlPaddingY + Commons.Style.space(2)
                    bordered: true
                    active: section.defaults && root.preferred === modelData
                    text: section.defaults ? label : ""
                    height: section.defaults ? implicitHeight : launchLabel.implicitHeight + 2 * verticalPadding
                    Accessible.role: section.defaults ? Accessible.RadioButton : Accessible.Button
                    Accessible.name: label
                    Accessible.checked: active
                    Accessible.onPressAction: clicked()
                    onClicked: {
                        if (!root.available || !root.menuOpen) return
                        if (section.defaults) root.setDefault(modelData)
                        else {
                            root.close()
                            root.launch(modelData)
                        }
                    }

                    Column {
                        id: launchLabel
                        visible: !section.defaults
                        anchors.centerIn: parent
                        spacing: Commons.Style.space(3)

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            textFormat: Text.PlainText
                            text: choice.modelData === "desktop" ? "󰍹" : choice.modelData === "tui" ? "󰨝" : "󰆍"
                            font.family: Commons.Style.font.family
                            font.pixelSize: Commons.Style.font.title
                            color: choice.foreground
                        }
                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            textFormat: Text.PlainText
                            text: choice.label
                            font.family: Commons.Style.font.family
                            font.pixelSize: choice.fontSize
                            color: choice.foreground
                        }
                    }
                }
            }
        }
    }
}
