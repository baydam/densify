import QtQuick
import QtQuick.Layouts

RowLayout {
    id: densityRow

    property alias label: densityLabel.label
    property alias multiplier: densityLabel.multiplier
    property real factor
    property real widthValue
    property real heightValue

    spacing: Sizes.densityColumnSpacing
    Layout.fillWidth: true

    signal widthPixelValueChanged(int widthPixelValue)
    signal heightPixelValueChanged(int heightPixelValue)

    DensityLabel {
        id: densityLabel
        label: label
        multiplier: multiplier
    }

    DensityInput {
        id: widthInput
        value: widthValue
        onPixelValueChanged: function (pixelValue) {
            widthPixelValueChanged(pixelValue);
        }
    }

    DensityInput {
        id: heightInput
        value: heightValue
        onPixelValueChanged: function (pixelValue) {
            heightPixelValueChanged(pixelValue);
        }
    }

    Component.onCompleted: {
        factor = parseFloat(multiplier.slice(0, -1));
    }
}
