import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    property real value: 0
    property int componentWidth: 120
    property int componentHeight: 48
    property int textInputWidth: 80
    property int textInputheight: 32
    property bool selected: false

    width: componentWidth
    height: componentHeight

    signal pixelValueChanged(int pixelValue)

    RowLayout {
        anchors.centerIn: parent
        spacing: 0
        Rectangle {
            Layout.preferredWidth: 98
            Layout.preferredHeight: 32
            TextField {
                id: numberField
                anchors.fill: parent
                text: value == 0 ? "" : Math.round(value).toString()
                font.pixelSize: 27
                color: selected ? Colors.accentColor : Colors.greyColor
                topPadding: 0
                bottomPadding: 0
                horizontalAlignment: TextInput.AlignRight
                validator: IntValidator {
                    bottom: 0
                    top: 9999
                }

                onActiveFocusChanged: selected = activeFocus

                background: Rectangle {
                    color: "transparent"
                }
                cursorDelegate: Rectangle {
                    visible: numberField.cursorVisible
                    anchors.verticalCenter: parent.verticalCenter
                    color: Colors.darkGreyColor
                    width: 2
                    onHeightChanged: height = 32
                }

                onTextChanged: {
                    if (selected) {
                        pixelValueChanged(text);
                    }
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: 22
            Layout.preferredHeight: 32
            Text {
                anchors.fill: parent
                text: "PX"
                font.pixelSize: 14
                font.weight: Font.Medium
                color: selected ? Colors.accentColor : Colors.lightGreyColor

                bottomPadding: 3
                verticalAlignment: Text.AlignBottom
                horizontalAlignment: Text.AlignHCenter
            }
        }
    }
    Rectangle {
        width: parent.width
        height: selected ? 2 : 1
        anchors.bottom: parent.bottom
        color: selected ? Colors.accentColor : Colors.lightGreyColor

        Behavior on color {
            ColorAnimation {
                duration: 200
            }
        }
    }
}
