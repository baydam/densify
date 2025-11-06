import QtQuick
import QtQuick.Layouts

Item {
    required property string label
    required property string multiplier

    property int bottomMargin: 10

    width: Sizes.densityLabelWidth
    height: Sizes.densityLabelHeight

    RowLayout {
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        spacing: 10

        Text {
            text: label
            font.pixelSize: Sizes.fontMedium
            font.weight: Font.Bold
            font.capitalization: Font.AllUppercase
            color: Colors.darkGreyColor
            Layout.alignment: Qt.AlignBottom
            Layout.bottomMargin: bottomMargin
        }

        Text {
            text: multiplier
            font.pixelSize: Sizes.fontMedium
            color: Colors.lightGreyColor
            Layout.alignment: Qt.AlignBottom
            Layout.bottomMargin: bottomMargin
        }
    }
}
