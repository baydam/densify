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

    DensityLabel {
        label: densityPerPixelRow.label
        multiplier: densityPerPixelRow.multiplier
    }
    PixelNumberInput {
        id: widthInput
        value: widthValue
    }

    PixelNumberInput {
        id: heightInput
        value: heightValue
    }
    Component.onCompleted: {
        factor = parseFloat(multiplier.slice(0, -1))
        console.log("Factory for " + label + " is " + factor)
    }
}
