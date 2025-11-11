import QtQuick
import QtQuick.Layouts

ColumnLayout {
    spacing: 0

    Text {
        id: logo
        text: "DENSIFY"
        font.pixelSize: Sizes.fontLarge + 3
        font.weight: Font.Bold
        color: Colors.accentColor
        Layout.topMargin: 40
        bottomPadding: 2
    }

    Text {
        id: subLogo
        anchors.top: logo.bottom
        text: "@bay_dam"
        font.pixelSize: Sizes.fontSmall
        color: Colors.lightGreyColor
        Layout.bottomMargin: 20
    }
}
