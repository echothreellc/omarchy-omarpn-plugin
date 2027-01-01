pragma Singleton
import QtQuick
QtObject {
    readonly property var font: ({ family: "monospace", bodySmall: 13, title: 20, subtitle: 16 })
    readonly property var spacing: ({ controlPaddingY: 6 })
    function space(value) { return value }
}
