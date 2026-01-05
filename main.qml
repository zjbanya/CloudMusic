import QtQuick 6.10
import QtQuick.Window
import QtQuick.Controls 6.10
import "./src"

ApplicationWindow  {
    id: window
    width: 1034
    height: 716
    minimumWidth: 1034
    minimumHeight: 716
    visible: true

    // flags: Qt.Window | Qt.FramelessWindowHint
    // flags: Qt.Window | Qt.CustomizeWindowHint | Qt.WindowMinMaxButtonsHint   // 保留原生框架但允许自定义


    FontLoader {
        id: iconFont
        source: "/otfs/Font Awesome 6 Free-Solid-900.otf"
    }

    MouseTitleBar{
        id: mouseWindow
        height: 60
        anchors{
            left: parent.left
            right: parent.right
            top: parent.top
        }

    }


    RightPage{

        id: rightRect
        width: window.width/* - leftRect.width*/
        color: "#f7f9fc"
        // property real left_right: leftRect.wdith
        anchors{
            // left: leftRect.right
            right: parent.right
            top: parent.top
            bottom: parent.bottom
        }
    }


    LeftPage{
        id: leftRect
        width: 205
        color: "#f0f3f6"
        anchors{
            top: parent.top
            left: parent.left
            bottom: parent.bottom
        }

    }

    // 播放栏
    PlayMusic{
        id: playerRectf
        height: 80
        color: "#ffffff"
        anchors{
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
    }

}

