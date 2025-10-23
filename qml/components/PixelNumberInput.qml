import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    property real value: 0
    property int componentWidth: 120
    property int componentHeight: 48
    property int textInputWidth: 80
    property int textInputheight: 32
    property bool selected: false

    Rectangle {
        Layout.preferredWidth: componentWidth
        Layout.preferredHeight: componentHeight
        RowLayout {
            anchors.centerIn: parent
            spacing: 0
            Rectangle {
                Layout.preferredWidth: 80
                Layout.preferredHeight: 32
                TextField {
                    id: numberField
                    anchors.fill: parent
                    text: value == 0 ? "" : Math.round(
                                           value * factor).toString()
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

                    // onTextChanged: numberField.text = (parseInt(
                    //                                        numberField.text) * factor).toString()
                    // onTextChanged: {

                    //     if (text !== "" && activeFocus) {
                    //         var num = parseInt(text)
                    //         if (!isNaN(num)) {
                    //             value = num
                    //         }
                    //     }
                    //     console.log(text)
                    // }
                    onTextEdited: {
                        console.log(factory)
                    }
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
                }
            }

            Rectangle {
                Layout.preferredWidth: 20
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
}
