import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../TitleBar"
import "../NavigationBar"
import "../MainContent"
import NexusQt  // 导入 C++ 单例

Window {
    id: root
    width: 1280
    height: 800
    visible: true
    title: qsTr("NexusQt")

    //无边框
    flags: Qt.FramelessWindowHint | Qt.Window |Qt.WindowSystemMenuHint |
           Qt.WindowMaximizeButtonHint | Qt.WindowMinimizeButtonHint

    // ==================== 监听全局信号 ====================
    Connections {
        target: SignalManager

        // 监听页面导航信号
        function onNavigateToPage(pageName) {
            console.log("[NexusQt] 收到全局导航信号:", pageName)
            mainContentArea.currentPage = pageName
        }

        // 监听主题切换信号
        function onThemeChanged(themeName) {
            console.log("[NexusQt] 主题切换:", themeName)
            // TODO: 实现主题切换逻辑
        }

        // 监听通知信号
        function onShowNotification(message, type) {
            console.log("[NexusQt] 通知:", message, "类型:", type)
            // TODO: 实现通知显示逻辑
        }
    }


    MouseArea
    {
        anchors.fill: parent
        property point clickPos: "0,0"
        property point lastMousePos: Qt.point(0, 0)

        /* 逻辑拖动窗口时闪烁，后面看*/
        //     onPressed: lastMousePos = Qt.point(mouseX, mouseY)
        //     onPositionChanged: {
        //     if (pressed) {
        //         var delta = Qt.point(mouseX - lastMousePos.x, mouseY - lastMousePos.y)
        //         window.setX(window.x + delta.x)
        //         window.setY(window.y + delta.y)
        //     }
        // }

        //拖动窗口，上面方法闪烁，暂时这样做
        onPressed: {
            root.startSystemMove()
        }

        // onClicked:
        // {
        //     BasicConfig.blankAreaClicked()
        // }
    }


    // 主布局
    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        // 标题栏
        TitleBar {
            Layout.fillWidth: true
            Layout.preferredHeight: 60
            targetWindow: root  // 传递窗口引用
        }

        // 内容区域（导航栏 + 主窗体）
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // 左侧导航栏
            NavigationBar {
                Layout.preferredWidth: 250
                Layout.fillHeight: true
            }

            // 右侧主窗体展示区
            MainContent {
                id: mainContentArea
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
        }
    }
}

