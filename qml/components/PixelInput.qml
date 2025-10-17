import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ColumnLayout {
    property int fieldWidth: 120
    property int fieldHeight: 48
    property bool selected: false

    Rectangle {
        Layout.preferredWidth: fieldWidth
        Layout.preferredHeight: fieldHeight

        RowLayout {
            anchors.centerIn: parent
            spacing: 0
            Rectangle {
                Layout.preferredWidth: 80
                Layout.preferredHeight: 32

                TextField {
                    id: numberField
                    anchors.fill: parent
                    font.pixelSize: 24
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
                }
            }

            Rectangle {
                Layout.preferredWidth: 20
                Layout.preferredHeight: 32
                Text {
                    anchors.fill: parent
                    text: "PX"
                    font.pixelSize: 12
                    color: selected ? Colors.accentColor : Colors.lightGreyColor
                    bottomPadding: 6

                    verticalAlignment: Text.AlignBottom
                    horizontalAlignment: Text.AlignHCenter
                }
            }
        }
        Rectangle {
            width: parent.width
            height: 2
            anchors.bottom: parent.bottom
            color: selected ? Colors.accentColor : "transparent"

            Behavior on color {
                ColorAnimation {
                    duration: 200
                }
            }
        }
    }
}
