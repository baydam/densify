import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {
    property real value: 0
    property bool selected: false

    width: Sizes.densityInputWidth
    height: Sizes.densityInputHeight

    signal pixelValueChanged(int pixelValue)

    RowLayout {
        anchors.centerIn: parent
        spacing: 0
        Rectangle {
            Layout.preferredWidth: Sizes.innerInputWidth
            Layout.preferredHeight: Sizes.innerInputHeight
            TextField {
                id: numberField
                anchors.fill: parent
                text: value == 0 ? "" : Math.round(value).toString()
                font.pixelSize: Sizes.fontLarge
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
                    onHeightChanged: height = Sizes.innerInputHeight
                }

                onTextChanged: {
                    if (selected) {
                        pixelValueChanged(text);
                    }
                }
            }
        }

        Rectangle {
            Layout.preferredWidth: Sizes.innerUnitWidth
            Layout.preferredHeight: Sizes.innerInputHeight
            Text {
                anchors.fill: parent
                text: "PX"
                font.pixelSize: Sizes.fontMedium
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
