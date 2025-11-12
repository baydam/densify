import QtQuick
import QtQuick.Layouts
import "components"
import "models"

Window {
    width: 480
    height: 580
    visible: true
    title: qsTr("Densify")

    DensifyModel {
        id: densifyModel
    }

    ColumnLayout {
        anchors.horizontalCenter: parent.horizontalCenter

        spacing: 0
        // Top Header
        Header {}
        //Table Header
        DensityHeader {}
        // Density Rows
        Repeater {
            model: densifyModel
            delegate: DensityRow {
                label: model.label
                multiplier: model.multiplier
                widthValue: model.width
                heightValue: model.height

                onWidthPixelValueChanged: function (widthPixelValue) {
                    updateSpareData(model, "width", widthPixelValue);
                }

                onHeightPixelValueChanged: function (heightPixelValue) {
                    updateSpareData(model, "height", heightPixelValue);
                }
            }
        }
    }

    // Function to update other values when one value changes
    function updateSpareData(model, column, value) {
        for (var i = 0; i < densifyModel.count; i++) {
            if (densifyModel.get(i).uid !== model.uid) {
                densifyModel.get(i)[column] = value / model.factor * densifyModel.get(i).factor;
            } else {
                densifyModel.get(i)[column] = value;
            }
        }
    }
}
