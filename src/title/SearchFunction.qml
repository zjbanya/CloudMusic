import QtQuick 6.10
// import QtQuick.Controls 6.10
import Qt5Compat.GraphicalEffects

Item{

    Image{
        width: 17
        height: width
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 16
        source: "/imgs/seach.svg"
        ColorOverlay{
            id: overlay
            anchors.fill: parent
            source: parent
            color: "#9ea5b3"
        }
        MouseArea{
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            hoverEnabled: true
            onEntered: overlay.color = "#5f6778"
            onExited: overlay.color = "#9ea5b3"
            onClicked:  console.log("search...没做")
            // propagateComposedEvents: true
        }
    }
    MouseArea{
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        propagateComposedEvents: true
        onClicked:  console.log("search...没做")
        // propagateComposedEvents: true
    }
}
