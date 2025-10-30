import QtQuick
import QtQuick.Layouts

RowLayout {
    id: densityPerPixelRow

    required property string label
    required property string multiplier
    property real factor
    property real widthValue
    property real heightValue

    spacing: 20
    Layout.fillWidth: true

    signal widthPixelValueChanged(int widthPixelValue)
    signal heightPixelValueChanged(int heightPixelValue)

    DensityLabel {
        label: densityPerPixelRow.label
        multiplier: densityPerPixelRow.multiplier
    }
    PixelNumberInput {
        id: widthInput
        value: widthValue
        onPixelValueChanged: function (pixelValue) {
            widthPixelValueChanged(pixelValue)
        }
    }

    PixelNumberInput {
        id: heightInput
        value: heightValue
        onPixelValueChanged: function (pixelValue) {
            heightPixelValueChanged(pixelValue)
        }
    }

    Component.onCompleted: {
        factor = parseFloat(multiplier.slice(0, -1))
    }
}
