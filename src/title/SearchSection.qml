import QtQuick 6.10
import QtQuick.Controls 6.10
import Qt5Compat.GraphicalEffects
import QtQuick.Layouts
import "../commonUI"

Item{
    // 这个项目已经做废了，以后请用更好的点按处理控件代替全局覆盖MouseArea -- FocusScope TapHandler
    property alias searchField: searchTextField // rightRect 坐标 mapFromItem 映射searchTextField坐标!!!
    property alias searchPop: searchPopup // rightRect 坐标 mapFromItem 映射searchTextField坐标!!!

    ListModel{
        id: searchSingModle
        ListElement{singName: "BUT U NINEONE"} // names 必须以小写字母开头，并应与给定模型中的所有元素通用。值必须是简单的常量；
        ListElement{singName: "老人と海"}
        ListElement{singName: "贝多芬"}
        ListElement{singName: "三叶"}
        ListElement{singName: "助眠"}
        ListElement{singName: "助眠"}
        ListElement{singName: "藤本树"}
        ListElement{singName: "超主人公"}
        ListElement{singName: "杂鱼"}
        ListElement{singName: "1"}
        ListElement{singName: "2"}
        ListElement{singName: "川井憲次"}
        ListElement{singName: "神的随波逐流"}
        ListElement{singName: "フクロウ～フクロウが知らせる客が来たと～(KOKIA) ／ダズビー COVER"}
        ListElement{singName: "星と僕らと"}
        ListElement{singName: "石塚玲依"}
        ListElement{singName: "晴る"}
        ListElement{singName: "one last kiss"}
        ListElement{singName: "HOYO-MiX"}
        ListElement{singName: "江南Style"}
        ListElement{singName: "独角"}
        ListElement{singName: "来自深渊"}
    }

    Rectangle { // Popup
        id: searchPopup
        z: 1000
        width:  750
        height:  0
        y: searchField.height + 24
        x: searchField.height
        radius: 10
        scale: 0.8
        opacity: 0
        /*  background: */
        Rectangle {
            id: searchBackground
            anchors.fill: parent
            radius: 10
            color: "#ffffff"
            DropShadow {
                z: -1
                anchors.fill: parent
                verticalOffset: -4
                radius: 10
                samples: 9
                spread: 0.0
                color: "#eaecef"
                source: parent
            }
        }

        function open() { // 开放打开接口
            searchPopup.opacity = 1
            searchPopup.scale = 1
            // searchPopup.width = 750
            searchPopup.height = 596
        }

        function close() { // 开放关闭接口
            searchPopup.opacity = 0
            searchPopup.scale = 0.9
            // searchPopup.width = 0
            searchPopup.height = 0
        }

        Behavior on height { NumberAnimation { duration: 100; easing.type: Easing.InQuint } }
        Behavior on scale { NumberAnimation { duration: 100; easing.type: Easing.OutQuint } }
        // Behavior on width { NumberAnimation { duration: 200; easing.type: Easing.OutCubic } }
        // Behavior on opacity { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }

        // 阻止内部点击事件冒泡到外部
        MouseArea {
            anchors.fill: parent
            propagateComposedEvents: false
            onPressed: (mouse) => { mouse.accepted = true }
            onClicked: (mouse) => { mouse.accepted = true }
        }

        Item {
            id: historyItem
            anchors {
                left: parent.left
                right: parent.right
                top: parent.top
                topMargin: 4
                leftMargin: 5
            }
            Label {
                id: sesarchLabel
                color: "#283248"
                scale: 0.7
                text: qsTr("搜索历史")
                font.pixelSize: 18
            }
            Text {
                id: removerIcon
                anchors.left: sesarchLabel.right
                anchors.verticalCenter: sesarchLabel.verticalCenter
                anchors.leftMargin: 5
                font.family: iconFont.name
                text: qsTr("\uf1f8")
                color: "#bdc0c6"
            }
            MouseArea{
                anchors.fill: removerIcon
                hoverEnabled: true
                onEntered:{
                    cursorShape = Qt.PointingHandCursor
                    removerIcon.color = "#5b6171"
                }
                onExited: removerIcon.color = "#bdc0c6"
                onClicked:{
                    // 动态创建模态确认窗口
                    var component = Qt.createComponent("../commonUI/ConfirmDialog.qml");
                    if (component.status === Component.Ready) {
                        var dialog = component.createObject(window, {onConfirm: function() { searchSingModle.clear() }});

                        dialog.open();
                    } else {
                        console.log("Component加载错误:", component.errorString());
                    }
                }
            }
        }

        Flow {
            id: signFlow
            anchors.top: historyItem.bottom
            anchors.left: historyItem.left
            anchors.right: historyItem.right
            anchors.topMargin: 32
            anchors.leftMargin: 10
            anchors.rightMargin: 30
            spacing: 10

            Repeater {
                id: historyRep
                model: searchSingModle
                property bool showAll: false
                delegate: Rectangle {
                    id: dataRect
                    width: Math.min(dataLabel.width + 25, 150)
                    height: dataLabel.height + 12
                    radius: 16
                    color: "#f2f3f4"
                    border.width: 1
                    border.color: "#e6e8ea"
                    visible: index < (historyRep.showAll ? searchSingModle.count : 17)

                    property bool isHovered: false

                    function getClearButtonRect() {
                        return Qt.rect(width - 20, -4, 20, 20);
                    }

                    Text {
                        id: clearDataLabel
                        anchors.top: dataRect.top
                        anchors.right: dataRect.right
                        anchors.topMargin: -4
                        anchors.rightMargin: -4
                        font.pixelSize: 15
                        font.family: iconFont.name
                        text: "\uf057"
                        color: mainMouseArea.clearButtonHovered ? "#646b7c" : "#757c89"
                        visible: dataRect.isHovered
                        z: 10
                    }

                    RowLayout {
                        id: rowLayout
                        anchors.fill: parent
                        spacing: 5
                        Label {
                            id: dataLabel
                            text: singName || ""
                            font.pixelSize: 12
                            color: "#646b7c"
                            elide: Text.ElideRight
                            Layout.fillWidth: true
                            Layout.maximumWidth: parent.width - 25
                            Layout.alignment: Qt.AlignHCenter
                        }
                    }

                    MouseArea {
                        id: mainMouseArea
                        anchors.fill: parent
                        hoverEnabled: true
                        property bool clearButtonHovered: false

                        onEntered: {
                            dataRect.isHovered = true
                            dataLabel.color = "#3b4458"
                            dataRect.color = "#e9eaec"
                            dataRect.border.color = "#dee0e3"
                            cursorShape = Qt.PointingHandCursor
                        }

                        onExited: {
                            dataRect.isHovered = false
                            clearButtonHovered = false
                            dataLabel.color = "#646b7c"
                            dataRect.color = "#f2f3f4"
                            dataRect.border.color = "#e6e8ea"
                        }

                        onPositionChanged: function(mouse) {
                            var clearRect = dataRect.getClearButtonRect();
                            var inClearArea = (mouse.x >= clearRect.x &&
                                               mouse.x <= clearRect.x + clearRect.width &&
                                               mouse.y >= clearRect.y &&
                                               mouse.y <= clearRect.y + clearRect.height);
                            if (inClearArea !== clearButtonHovered) {
                                clearButtonHovered = inClearArea;
                                cursorShape = inClearArea ? Qt.PointingHandCursor : Qt.ArrowCursor;
                            }
                        }

                        onClicked: function(mouse) {
                            var clearRect = dataRect.getClearButtonRect();
                            var inClearArea = (mouse.x >= clearRect.x &&
                                               mouse.x <= clearRect.x + clearRect.width &&
                                               mouse.y >= clearRect.y &&
                                               mouse.y <= clearRect.y + clearRect.height);
                            if (inClearArea) {
                                searchSingModle.remove(index);
                            } else {
                                searchField.text = singName;
                                searchPop.close();
                            }
                        }
                    }
                }
            }

           // 写废了。。。。。。。。。。。。。。。。。。。。。
            Rectangle {             // 下拉/收起按钮单独放在 Flow 末尾
                id: toggleButton
                width: 23
                height: 23
                radius: 15
                color: "transparent"
                border.width: 1
                border.color: "#e6e8ea"
                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    onEntered: {
                        toggleButton.color = "#e9eaec"
                        toggleButton.border.color = "#dee0e3"
                        cursorShape = Qt.PointingHandCursor
                    }
                    onExited: {
                        toggleButton.color = "transparent"
                        toggleButton.border.color = "#e6e8ea"
                    }
                    onClicked: {
                        historyRep.showAll = !historyRep.showAll
                    }
                }
                Text {
                    anchors.centerIn: parent
                    text: "⌵"
                    rotation: historyRep.showAll ? 180 : 0
                    font.pixelSize: 16
                    color: "#646b7c"
                }
            }
        }

    }

    SearchFunction{
        id: searchIcon
        width: 45
        height: searchTextField.height
        x: searchTextField.x + 35
        z: 3
        anchors.verticalCenter: searchRow.verticalCenter
    }


    Row{
        id: searchRow
        anchors.left: parent.left

        height: 35
        spacing: 10
        anchors.leftMargin: 36
        anchors.verticalCenter: parent.verticalCenter
        // backForward

        BackForward{
            id: backForwardRect
            radius: 6
            width: 29
            height: 35
            color: "transparent"
            border.width: 1
            border.color: "#e5e7eb"
        }

        // searchTextField
        SearchBox{
            id: searchTextField
            height: 35
            width: 260
            placeholderText: qsTr("Mermaid Rhapsody -ふたり")
            leftPadding: 47
            placeholderTextColor: "#bdbfce"
            verticalAlignment: Text.AlignVCenter
            color: "#283248"
        }

        // Wic
        WicBox{
            id: soundHoundRect
            radius: 8
            width: 35
            height: width
            color: "#f6eef7"
            border.width: 1
            border.color: "#f7e4e3"
        }
    }
}

