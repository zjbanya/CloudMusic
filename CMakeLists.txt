cmake_minimum_required(VERSION 3.16)

project(CloudMusic VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

# -------------------------
# 查找 Qt6 模块
# -------------------------
find_package(Qt6 6.2 REQUIRED COMPONENTS
    Quick
    QuickControls2
    # Gui
    # Widgets
)

# -------------------------
# 全局资源
# -------------------------
qt_add_resources(APP_RESOURCES res.qrc)

# -------------------------
# 可执行文件
# -------------------------
qt_add_executable(appCloudMusic
    main.cpp
    ${APP_RESOURCES}

)

# -------------------------
# QML 模块
# -------------------------
qt_add_qml_module(appCloudMusic
    URI CloudMusic
    VERSION 1.0
    QML_FILES
        main.qml
        src/LeftPage.qml
        src/PlayMusic.qml
        src/RightPage.qml
        src/MouseTitleBar.qml
        src/title/MiniAndMax.qml
        src/title/UserCommonSetting.qml
        src/title/SearchSection.qml
        src/title/SearchFunction.qml
        src/commonUI/SearchBox.qml
        src/commonUI/BackForward.qml
        src/commonUI/WicBox.qml
        src/commonUI/ConfirmDialog.qml
)

# -------------------------
# 链接 Qt 库
# -------------------------
target_link_libraries(appCloudMusic
    PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    # Qt6::Gui
    # Qt6::Widgets
)

if(WIN32)
    target_link_libraries(appCloudMusic PRIVATE dwmapi)
endif()

# -------------------------
# 安装规则
# -------------------------
include(GNUInstallDirs)
install(TARGETS appCloudMusic
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# -------------------------
# Target 属性
# -------------------------
set_target_properties(appCloudMusic PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)
