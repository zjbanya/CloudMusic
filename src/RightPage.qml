import QtQuick 6.10
import QtQuick.Controls 6.10
import Qt5Compat.GraphicalEffects
import "./title"
// 右边的栏
Rectangle{


    SearchSection{
        id: searchRect
        height: 60
        // left: leftRect.Left_left
        x: leftRect.x + leftRect.width   // 硬编码 Hard Coded 可优化optmize
    }

    MouseArea {  // 全局遮罩
        z: -1                     //  qml 是有严格的层级关系的
        anchors.fill: parent
        propagateComposedEvents: true
        hoverEnabled: false

        onPressed: function(mouse) { // bug
            // 把 MouseArea 的本地坐标映射到 searchField 的坐标系
            var p = searchRect.searchField.mapFromItem(this, mouse.x, mouse.y)
            console.log(p.x+ " "+ p.y)
            console.log(searchRect.searchField.x)
            console.log(searchRect.searchField.y)
            // 如果点击点不在 searchField 内，就取消焦点
            if (p.x < 0 || p.y < 0 || p.x > searchRect.searchField.width || p.y > searchRect.searchField.height) {
                searchRect.searchField.focus = false
                searchRect.searchPop.close()
            }
            // 允许事件继续传递
            mouse.accepted = false
        }
    }
    // UserPixtrue UserNmae VIP AngleDown AngleDown Envelope Setting Skin SplitLines
    UserCommonSetting{
        id: logIn
        width: 60
        height: 60
        anchors{
            right: miniMax.left
            top: parent.top
        }
    }
    // mini模式 minimize maxmize OR restoreWindow close
    MiniAndMax{
        id: miniMax
        height: 60
        width: 60
        anchors{
            right: parent.right
            top: parent.top
        }
    }

}
