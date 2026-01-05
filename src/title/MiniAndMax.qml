import QtQuick 6.10

Item{

    property alias innerRow_rightPadding: minRow.rightPadding

    Row{
        id: minRow
        spacing: 5
        rightPadding: 33
        anchors{
            verticalCenter: parent.verticalCenter
            right: parent.right
        }
        // mini模式
        Item {
            id: miniWindowBtn
            width: 15
            height: 30
            Text {
                id: miniWindowIcon
                text: qsTr("\uf066")  // Font Awesome 最小化窗口mini图标
                font.family: iconFont.name  // 使用之前加载的字体
                font.pixelSize: 16
                color: "#7b8290"
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: miniWindowIcon.color = "#4a5568"  // 悬停颜色
                onExited: miniWindowIcon.color = "#7b8290"   // 恢复正常颜色
                // onPressed: miniWindowIcon.scale = 0.9  // 如果用Rectangle做root 就可以开启这个缩放特效
                // onReleased: miniWindowIcon.scale = 1.0
                onClicked: {
                    // 这里添加最小化窗口的代码
                    console.log("这部分功能还没做")
                    // window.showMinimized()
                }
            }
        }
        // 最小化 minimize
        Item {
            id: minimizeBtn
            width: 30
            height: 30
            y: maximizeBtn.y - 6
            Text {
                id: minimizeIcon
                text: qsTr("\uf2d1")  // Font Awesome 最小化图标
                font.family: iconFont.name  // 使用之前加载的字体
                font.pixelSize: 16
                color: "#7b8290"
                anchors.centerIn: parent
            }

            MouseArea {
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: minimizeIcon.color = "#4a5568"  // 悬停颜色
                onExited: minimizeIcon.color = "#7b8290"   // 恢复正常颜色
                // onPressed: minimizeBtn.scale = 0.9  // 如果用Rectangle做root 就可以开启这个缩放特效
                // onReleased: minimizeBtn.scale = 1.0
                onClicked: {
                    // 这里添加最小化窗口的代码
                    console.log("最小化按钮被点击")
                    window.showMinimized()
                }
            }
        }
        // 最大或还原化窗口 maxmize OR restoreWindow
        Item{
            id: maximizeBtn
            width: 15
            height: 30
            anchors.verticalCenter: parent.verticalCenter
            Rectangle{
                id: maximizeIcon
                width: 15
                height: width
                radius: 3
                border.width: 2
                border.color: "#7b8290"
                anchors.verticalCenter: parent.verticalCenter
                color: "transparent"
            }
            // Text{
            //     id: maximizeIcon
            //     text: window.visibility === Window.Maximized ? "\uf2d2" : "\uf2d0"
            //     font.family: iconFont.name
            //     font.pixelSize: minimizeIcon.font.pixelSize
            //     color: "#7b8290"
            //     anchors.centerIn: parent
            // }

            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor // 指针光标，通常用于超链接等可点击元素。
                onEntered: maximizeIcon.border.color = "#4a5568"
                onExited: maximizeIcon.border.color = "#7b8290"
                // onPressed: maximizeBtn.scale = 0.9
                // onReleased: maximizeBtn.scale = 1.0
                onClicked:{
                    console.log("最大化/还原按钮被点击")
                    if(window.visibility === Window.Maximized){
                        window.showNormal()
                    }else{
                        window.showMaximized()
                    }
                }
            }
        }
        // 关闭 close
        Item{
            id: closeBtn
            width: 30
            height: 30
            anchors.verticalCenter: parent.verticalCenter
            Text{
                id: closeIcon
                text: qsTr("\uf00d")
                font.family: iconFont.name
                font.pixelSize: minimizeIcon.font.pixelSize + 3
                color: "#7b8290"
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered:{
                    closeIcon.color = "#e53e3e"
                    // closeBtn.border.color = "#7b8290"
                }
                onExited:{
                    closeIcon.color = "#7b8290"
                    // closeBtn.border.color = "#7b8290"
                }
                // onPressed: closeBtn.scale = 0.9
                // onReleased: closeBtn.scale = 1.0
                onClicked: {
                    console.log("关闭按钮被点击")
                    window.close()
                }
            }
        }
    }
}
