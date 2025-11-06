import QtQuick
import QtQuick.Layouts

Item {
    required property string label
    required property string multiplier

    property int bottomMargin: 10

    width: 124
    height: 48

    RowLayout {
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        spacing: 10

        Text {
            text: label
            font.pixelSize: 14
            font.weight: Font.Bold
            font.capitalization: Font.AllUppercase
            color: Colors.darkGreyColor
            Layout.alignment: Qt.AlignBottom
            Layout.bottomMargin: bottomMargin
        }

        Text {
            text: multiplier
            font.pixelSize: 14
            color: Colors.lightGreyColor
            Layout.alignment: Qt.AlignBottom
            Layout.bottomMargin: bottomMargin
        }
    }
}
