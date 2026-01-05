import QtQuick 6.10



Rectangle{
    id: soundHoundRect
    z: 1000
    radius: 8
    width: 35
    height: width
    color: "#f6eef7"
    border.width: 1
    border.color: "#f7e4e3"
    Image {
        id: soundIcon
        sourceSize.height: 18
        sourceSize.width: 18
        anchors.centerIn: parent
        source: "/imgs/Mic_1.png"
    }
    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onEntered: {
            soundHoundRect.color = "#f6e6f4"
            soundHoundRect.border.color = "#f7dbe0"
        }
        onExited:{
            soundHoundRect.color = "#f6eef7"
            soundHoundRect.border.color = "#f7e4e3"
        }
        onClicked:{
            // searchPopup.close()
            soundHoundRect.color = "#e2e5e9"
            soundHoundRect.border.color = "#d0d2d9"
        }
        onPressed:{
            soundHoundRect.color = "transparent"
            soundHoundRect.border.color = "#e5e7eb"
            searchPop.close()
        }
    }
}

