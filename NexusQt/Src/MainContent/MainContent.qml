import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import "../Pages/ButtonPages"

// 主窗体内容区
Rectangle {
    id: mainContent
    color: "#ffffff"
    
    // 当前显示的页面
    property string currentPage: "home"  // home, button, toolbutton, textfield, etc.

    // 页面映射函数
    function getPageIndex(pageName) {
        switch(pageName.toLowerCase()) {
            case "button": return 1
            case "toolbutton": return 2
            case "roundbutton": return 3
            case "delaybutton": return 4
            // 后续添加其他页面...
            default: return 0  // 默认显示首页
        }
    }

    // 页面切换容器
    StackLayout {
        anchors.fill: parent
        currentIndex: getPageIndex(currentPage)

        // 首页
        Item {
            ScrollView {
                anchors.fill: parent
                anchors.margins: 20
                clip: true
                
                // 调整滚动条样式
                ScrollBar.vertical.policy: ScrollBar.AsNeeded
                ScrollBar.vertical.interactive: true
                
                // 优化滚动性能
                contentWidth: availableWidth

                // 调整滚动速度
                Component.onCompleted: {
                    var flickableItem = contentItem
                    if (flickableItem) {
                        flickableItem.flickDeceleration = 1500
                        flickableItem.maximumFlickVelocity = 3000
                        flickableItem.boundsBehavior = Flickable.StopAtBounds
                    }
                }

                ColumnLayout {
                    width: mainContent.width - 40
                    spacing: 20

                    // 面包屑导航
                    Label {
                        text: "欢迎使用 NexusQt"
                        font.pixelSize: 14
                        color: "#999999"
                        Layout.fillWidth: true
                    }

                    // 主标题
                    Label {
                        text: "邮箱：goden1218@outlook.com"
                        font.bold: true
                        font.pixelSize: 14
                        color: "#333333"
                        Layout.fillWidth: true
                    }

            // 分割线
            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#e0e0e0"
            }

            // 欢迎内容
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 20

                // 简介区域
                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 150
                    color: "#f8f9fa"
                    radius: 8
                    border.color: "#e0e0e0"
                    border.width: 1

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 10

                        Label {
                            text: "📦 关于 NexusQt"
                            font.pixelSize: 18
                            font.bold: true
                            color: "#333333"
                        }

                        Label {
                            text: "这是一个 Qt QML 综合组件库和学习平台，包含了所有基础控件、布局管理、动画效果等内容。\n点击左侧导航栏选择您想要查看的组件，右侧将显示详细的示例代码和使用说明。"
                            font.pixelSize: 14
                            color: "#666666"
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }
                    }
                }

                // 快速入口卡片网格
                Label {
                    text: "快速入口"
                    font.pixelSize: 20
                    font.bold: true
                    color: "#333333"
                }

                GridLayout {
                    Layout.fillWidth: true
                    columns: 3
                    rowSpacing: 15
                    columnSpacing: 15

                    Repeater {
                        model: [
                            { title: "📦 基础控件", description: "Button、TextField、CheckBox 等", count: "30+ 组件" },
                            { title: "🎨 布局管理", description: "RowLayout、GridLayout 等", count: "5 种布局" },
                            { title: "💬 对话框", description: "Dialog、Popup、Menu 等", count: "8 种对话框" },
                            { title: "🎬 动画效果", description: "属性动画、过渡动画等", count: "10+ 动画" },
                            { title: "📋 列表视图", description: "ListView、GridView 等", count: "6 种视图" },
                            { title: "🔧 综合示例", description: "登录界面、仪表盘等", count: "5 个示例" }
                        ]

                        delegate: Rectangle {
                            Layout.fillWidth: true
                            Layout.preferredHeight: 120
                            color: "#ffffff"
                            radius: 8
                            border.color: cardMouseArea.containsMouse ? "#2196F3" : "#e0e0e0"
                            border.width: 2

                            Behavior on border.color {
                                ColorAnimation { duration: 200 }
                            }

                            MouseArea {
                                id: cardMouseArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor

                                onClicked: {
                                    console.log("点击卡片:", modelData.title)
                                    // TODO: 跳转到对应分类
                                }
                            }

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 15
                                spacing: 8

                                Label {
                                    text: modelData.title
                                    font.pixelSize: 16
                                    font.bold: true
                                    color: "#333333"
                                }

                                Label {
                                    text: modelData.description
                                    font.pixelSize: 13
                                    color: "#666666"
                                    wrapMode: Text.WordWrap
                                    Layout.fillWidth: true
                                }

                                Item { Layout.fillHeight: true }

                                Label {
                                    text: modelData.count
                                    font.pixelSize: 12
                                    color: "#2196F3"
                                    font.bold: true
                                }
                            }
                        }
                    }
                }
            }

                    // 底部占位
                    Item {
                        Layout.fillHeight: true
                    }
                }
            }
        }

        // Button 详情页（索引 1）
        ButtonDetailPage {
        }

        // ToolButton 详情页（索引 2）
        ToolButtonDetailPage {
        }

        // RoundButton 详情页（索引 3）
        RoundButtonDetailPage {
        }

        // DelayButton 详情页（索引 4）
        DelayButtonDetailPage {
        }
    }
}
