pragma Singleton

import QtQuick

QtObject {
    id: sizes

    // MainWindow
    property int windowWidth: 480
    property int windowHeight: 580
    // DensityHeader
    property int densityHeaderHeight: 32
    // DensityLabel
    property int densityLabelWidth: 124
    property int densityLabelHeight: 48
    // DensityInput
    property int densityInputWidth: 120
    property alias densityInputHeight: sizes.densityLabelHeight
    property int innerInputHeight: 32
    property int innerInputWidth: sizes.densityInputWidth - sizes.innerUnitWidth
    property int innerUnitWidth: 24
    // Density Spacing
    property int densityColumnSpacing: 20
    // Fonts Sizes
    property int fontLarge: 27
    property int fontMedium: 14
    property int fontSmall: 10
}
