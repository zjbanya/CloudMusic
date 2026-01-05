import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects

Dialog {
    property var onConfirm: null   // 回调函数

    id: dlg
    modal: true
    anchors.centerIn: parent
    width: 442
    height: 222

    Overlay.modal: Rectangle {
        color: "transparent"
    }

    background: Rectangle {
        id: confirmRect
        radius: 12
        color: "#ffffff"
        layer.enabled: true
        layer.effect: DropShadow {
            radius: 10
            samples: 16
            spread: 0.1
            color: "#f5f5f5"
            // verticalOffset:
        }
    }


    Text{
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.topMargin: 10
        anchors.rightMargin: 10
        width: 20
        height: 20

        font.pixelSize: 20
        id: closeTextIcon
        text: "✕"
        color: "#9398a3"
        MouseArea {
            anchors.fill: parent
            onClicked: dlg.close()
            hoverEnabled: true
            onEntered: closeTextIcon.color = "#505767"
            onExited: closeTextIcon.color = "#9398a3"
            cursorShape: Qt.PointingHandCursor
        }
    }

    ColumnLayout {
        // anchors.fill: parent
        anchors.margins: 20
        spacing: 40
        anchors.centerIn: parent
        Label {
            id: confirmLabel
            Layout.alignment: Qt.AlignHCenter
            text: qsTr("确定要清空搜索历史吗？")
            font.pixelSize: 22
            color: "#4e576d"
            font.weight: Font.DemiBold   // 或 Font.Bold
            Layout.fillWidth: true // 项目将在遵守给定限制的前提下尽可能宽。
        }
        Rectangle{
            id: confirmText
            Layout.alignment: Qt.AlignHCenter
            width: 170
            height: 42
            color: "#fc3d4f"
            radius: 20

            gradient: Gradient {
                GradientStop { id: color1; position: 0.0; color: "#fc3b5b" }   // 渐变起点
                GradientStop { id: color2; position: 1.0; color: "#fc3d49" }   // 渐变终点
            }

            Label {
                anchors.centerIn: parent
                text: qsTr("确定")
                font.pixelSize: 16
                color: "#fff5f6"
                Layout.fillWidth: true // 项目将在遵守给定限制的前提下尽可能宽。
            }
            MouseArea{
                anchors.fill: confirmText
                hoverEnabled: true
                onEntered: {
                    color1.color = "#e33552"
                    color2.color = "#e33742"
                }
                onExited: {
                    color1.color = "#fc3b5b"
                    color2.color = "#fc3d49"
                }
                onClicked: {
                    if(onConfirm) onConfirm();
                    dlg.close()
                }
            }
        }
    }
}
