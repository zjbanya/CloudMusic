import QtQuick 6.10

Rectangle{
    Text{
        id: leftAngleIcon
        anchors.centerIn: parent
        font.family: iconFont.name
        text: qsTr("\uf104")
        color: "#7b8290"
    }
    MouseArea{
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onEntered: {
            backForwardRect.color = "#e2e5e9"
            backForwardRect.border.color = "#d0d2d9"
        }
        onExited:{
            backForwardRect.color = "transparent"
            backForwardRect.border.color = "#e5e7eb"
        }
        onClicked:{
            // propagateComposedEvents: false
            searchField.focus = false
            searchPopup.close()
        }
    }
}
