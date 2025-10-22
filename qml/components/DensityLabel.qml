import QtQuick
import QtQuick.Layouts

Item {
    id: densityLabel

    property string label: ""
    property string multiplier: ""
    property int bottomMargin: 10

    width: 130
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
