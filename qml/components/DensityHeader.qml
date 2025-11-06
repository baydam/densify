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

    spacing: Sizes.densityColumnSpacing
    Layout.fillWidth: true
    Layout.preferredHeight: Sizes.densityHeaderHeight

    Repeater {
        model: headerTitleModel
        delegate: Text {
            text: title
            font.pixelSize: Sizes.fontMedium
            font.weight: Font.Medium
            color: Colors.accentColor
            Layout.preferredWidth: title === "DENSITY" ? Sizes.densityLabelWidth : Sizes.densityInputWidth
        }
    }
}
