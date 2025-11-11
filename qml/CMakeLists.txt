set_source_files_properties(
    themes/Colors.qml PROPERTIES,
    themes/Sizes.qml PROPERTIES
    QT_QML_SINGLETON_TYPE TRUE
)

qt_add_qml_module(densifyUI
    URI densify
    VERSION 1.0
    OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/qml/densify
    QML_FILES
        Main.qml
        # Components
        components/DensityLabel.qml
        components/DensityRow.qml
        components/DensityHeader.qml
        components/DensityInput.qml
        components/Header.qml
        # Model
        models/DensifyModel.qml
        # Themes
        themes/Colors.qml
        themes/Sizes.qml
)


