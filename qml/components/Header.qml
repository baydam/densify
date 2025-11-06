import QtQuick
import QtQuick.Layouts

RowLayout {
    ListModel {
        id: headerTitleModel
        ListElement {
            title: "DENSITY"
        }
        ListElement {
            title: "WIDTH"
        }
        ListElement {
            title: "HEIGHT"
        }
    }

    spacing: 20
    Layout.fillWidth: true
    Layout.preferredHeight: 32

    Repeater {
        model: headerTitleModel
        delegate: Text {
            text: title
            font.pixelSize: 14
            font.weight: Font.Medium
            color: Colors.accentColor
            Layout.preferredWidth: title === "DENSITY" ? 124 : 120
        }
    }
}
