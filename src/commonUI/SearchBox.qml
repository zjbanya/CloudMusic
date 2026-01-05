import QtQuick 6.10
import QtQuick.Controls 6.10
import Qt5Compat.GraphicalEffects

TextField{
    Timer {
        id: popupDelayTimer
        interval: 800
        repeat: false
        onTriggered: searchPopup.open()
    }
    onActiveFocusChanged: {
        if (activeFocus) { // 聚焦时innerRect 不渐变
            innerRect.gradientStop = 0
            innerRect.gradientColor = "#f7f9fc"
            popupDelayTimer.running = true
        } else {           // 不聚焦时innerRect 默认渐变
            innerRect.gradientStop = 1
            innerRect.gradientColor = "#ebf0fb"
            popupDelayTimer.running = false
        }
    }

    background: Rectangle { // 外部矩形
        id: outsideRect
        anchors.fill: parent
        radius: 8
        gradient: Gradient{
            orientation: Gradient.Horizontal
            GradientStop{color:"#dae7f9"; position: 0.0}
            GradientStop{color:"#f6e1f1"; position: 1.0}
        }
        Rectangle{ // 内部矩形

            id:  innerRect
            radius: 8
            anchors.fill: parent
            anchors.margins: 1 // 边距
            property real gradientStop: 1
            property string gradientColor: "#ebf0fb"

            gradient: Gradient{
                id: gradient
                orientation: Gradient.Horizontal
                GradientStop{color: innerRect.gradientColor; position: 0.0}
                GradientStop{color:"#f7e3f0"; position: innerRect.gradientStop}
            }
        }
    }
}

