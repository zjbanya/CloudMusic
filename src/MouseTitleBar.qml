import QtQuick 6.10
// 拖动窗口
Item{ // Item更轻量，渲染开销小 而且不可见
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true

        property bool pressedWhileMaximized: false
        property real dragOffsetX: 0
        property real dragOffsetY: 0
        property point mouseScreenPos: Qt.point(0,0)

        onPressed: (mouse) => { // bug
            // pressedWhileMaximized = window.visibility === Window.Maximized
            // if (pressedWhileMaximized) {
            //     dragOffsetX = mouse.x
            //     dragOffsetY = mouse.y
            //     mouseScreenPos = Qt.point(mouse.globalX, mouse.globalY)
            //                // console.log(mouse.globalX)
            //                // console.log(mouseScreenPos.y)
            // }
        }

        onPositionChanged: (mouse) => {  // bug
                                // console.log("全局坐标:", mouse.globalY)
            if (!pressed) return

            if (!pressedWhileMaximized) {
                window.startSystemMove()
                return
            }

            // 最大化 -> 恢复
            // window.showNormal() // bug

            // Qt.callLater(() => { // bug
            //
            //     window.x = mouseScreenPos.x - dragOffsetX// mouseScreenPos.x -  Nun
            //     window.y = mouseScreenPos.y - dragOffsetY  // mouseScreenPos.y - Nun
            //     window.startSystemMove()
            //                  // console.log(dragOffsetX)
            //                  // console.log(dragOffsetY)
            //                  // console.log(mouseScreenPos.x)
            //                  // console.log(mouseScreenPos.y)
            // })

            pressedWhileMaximized = false
        }

        onDoubleClicked: {
            if (window.visibility === Window.Maximized)
                window.showNormal()
            else
                window.showMaximized()
        }
    }
}
