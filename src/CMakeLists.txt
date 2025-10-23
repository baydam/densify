set(sources main.cpp)
qt_add_resources(sources ../resources/assets.qrc)
qt_add_executable(densifyApp ${sources})

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(densifyApp PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSpeechToText
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(densifyApp
    PRIVATE Qt6::Quick
    PRIVATE densifyUI
)

include(GNUInstallDirs)
install(TARGETS densifyApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
