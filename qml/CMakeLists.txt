qt_add_qml_module(densifyUI
    URI densify
    VERSION 1.0
    QML_FILES
        Main.qml
)

target_link_libraries(densifyUI
    PRIVATE densifyUI.Components
)

add_subdirectory(components)
