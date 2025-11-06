cmake_minimum_required(VERSION 3.16)

project(NexusQt VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 6.4 REQUIRED COMPONENTS Quick QuickControls2)

qt_standard_project_setup()

qt_add_executable(appNexusQt
    main.cpp
    res.qrc
    SignalManager.h
    SignalManager.cpp
)

qt_add_qml_module(appNexusQt
    URI NexusQt
    VERSION 1.0
    QML_FILES Main.qml
    QML_FILES Src/TitleBar/TitleBar.qml
    QML_FILES Src/NavigationBar/NavigationBar.qml
    QML_FILES Src/MainContent/MainContent.qml
    QML_FILES Src/commonUI/NexusQt.qml
    QML_FILES Src/Pages/ButtonPages/ButtonDetailPage.qml
    QML_FILES Src/Pages/ButtonPages/ToolButtonDetailPage.qml
    QML_FILES Src/Pages/ButtonPages/RoundButtonDetailPage.qml
    QML_FILES Src/Pages/ButtonPages/DelayButtonDetailPage.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appNexusQt PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appNexusQt
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appNexusQt
    PRIVATE Qt6::Quick Qt6::QuickControls2
)

include(GNUInstallDirs)
install(TARGETS appNexusQt
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
