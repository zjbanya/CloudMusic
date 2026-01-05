import QtQuick 6.10
import Qt5Compat.GraphicalEffects

Item{


    Row{
        id: userLogInRow
        spacing: 7
        rightPadding: miniMax.innerRow_rightPadding
        anchors{
            verticalCenter: parent.verticalCenter
            right: parent.left
        }
        // 用户图像 UserPictrue
        Rectangle {
            id: userPictrue
            width: 30
            height: 30
            radius: width / 2
            border{
                color: "#f1f3f7"
                width: 1
            }
            Image {
                id: btnImage
                width: parent.width
                height: parent.height
                source: "/imgs/QQ20251115-191121.png"
                anchors.centerIn: parent
                mipmap: true
                smooth: true
                fillMode: Image.PreserveAspectCrop

                layer.enabled: true // Item 分层enabled layer
                layer.effect: OpacityMask { // 应用效果use effect
                    maskSource: Rectangle {
                        width: btnImage.width
                        height: btnImage.height
                        radius: width / 2
                    }
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: console.log("登录Login...未做")
            }
        }

        Item{ // 用户名字 UserName
            id: userNmae
            width: 38
            height: 30
            y: + 6
            Text{
                id: userNameLogInText
                text: qsTr("黑岩刚")
                color: "#7b8290"
                font.pixelSize: 13
            }
            MouseArea{
                anchors.fill: userNameLogInText
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: userNameLogInText.color = "#4a5568"
                onExited: userNameLogInText.color = "#7b8290"
                onClicked:{
                    console.log("登录Login...未做")
                }
            }
        }

        Item{ // vip
            id: vipRect
            width: 45
            height: 30

            Rectangle{
                width: 47
                height: 14
                color: "#2c2828"
                radius: width / 2
                anchors.verticalCenter: parent.verticalCenter

                Text{
                    id: vipIcon
                    z: 2
                    text: qsTr("\uf51f")
                    font.family: iconFont.name
                    font.pixelSize: 17
                    color: "#fd3e4a"

                    anchors.verticalCenter: parent.verticalCenter
                }
                Rectangle{
                    width: parent.height + 4
                    height: width
                    radius: width / 2
                    color: "#f7f9fc"
                    anchors.centerIn: vipIcon
                    anchors.verticalCenter: parent.verticalCenter
                    Text{
                        // x: +20
                        leftPadding: 20
                        text: qsTr("VIP∙叁")
                        color: "#edd6d2"
                        font.bold: true
                        font.pixelSize: 7
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
            }
            MouseArea{
                anchors.fill: vipRect
                onClicked:{
                    console.log("vip...未做")
                }
            }
        }
        Item{ // 下角 angleDown
            id: angleDownRect
            width: 20
            height: 30
            Text{
                id: angleDownIcon
                text:qsTr("\uf107")
                font.family: iconFont.name
                font.pixelSize: 15
                color: "#7b8290"
                anchors.centerIn: parent
            }

            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onEntered: angleDownIcon.color = "#4a5568"
                onExited: angleDownIcon.color = "#7b8290"
                onClicked:{
                    console.log("下角angleDown...未做")
                }
            }
        }
        Item{ // 邮件 envelope
            id: envelopeRect
            width: 20
            height: 30
            Text{
                id: evvelopeIcon
                text: qsTr("\uf0e0")
                font.family: iconFont.name
                font.pixelSize: 17
                color: "#7b8290"
                anchors.centerIn: parent
            }

            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: evvelopeIcon.color = "#4a5568"
                onExited: evvelopeIcon.color = "#7b8290"
                onClicked:{
                    console.log("邮件envelop...未做")
                }
            }
        }
        Item{ // 设置 setting
            id: settingRect
            width: 20
            height: 30
            Text{
                id: settingIcon
                text: qsTr("\uf013")
                font.family: iconFont.name
                font.pixelSize: 17
                color: "#7b8290"
                anchors.centerIn: parent
            }

            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: settingIcon.color = "#4a5568"
                onExited: settingIcon.color = "#7b8290"
                onClicked:{
                    console.log("设置setting...未做")
                }
            }
        }
        Item{ // 皮肤skin
            id: skinRcect
            width: 20
            height: 30
            Text{
                id: skinIcon
                text: qsTr("\uf553")
                font.family: iconFont.name
                font.pixelSize: 17
                color: "#7b8290"
                anchors.centerIn: parent
            }

            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                onEntered: skinIcon.color = "#4a5568"
                onExited: skinIcon.color = "#7b8290"
                onClicked:{
                    console.log("皮肤skin...未做")
                }
            }
        }
        Item{ // | splitLines
            id: splitLinesRcect
            width: 10
            height: 25
            Text{
                id: splitLinesIcon
                text: qsTr("|")
                font.pixelSize: 15
                font.weight: 10
                color: "#b0b2b5"
                anchors.centerIn: parent
            }
        }
    }
}
