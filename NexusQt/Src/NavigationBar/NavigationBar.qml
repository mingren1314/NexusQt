import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import NexusQt  // 导入 C++ 单例

// 左侧导航栏
Rectangle {
    id: navigationBar
    color: "#f5f5f5"

    // 导航数据模型
    property var navigationData: [
        {
            title: "基础控件",
            expanded: false,
            subCategories: [
                { name: "按钮类", expanded: false, items: ["Button", "ToolButton", "RoundButton", "DelayButton"] },
                { name: "输入类", expanded: false, items: ["TextField", "TextArea", "SpinBox"] },
                { name: "选择类", expanded: false, items: ["CheckBox", "RadioButton", "Switch", "ComboBox"] },
                { name: "滑动类", expanded: false, items: ["Slider", "RangeSlider", "Dial"] },
                { name: "指示器类", expanded: false, items: ["ProgressBar", "BusyIndicator"] }
            ]
        },
        {
            title: "布局管理",
            expanded: false,
            subCategories: [
                { name: "布局", expanded: false, items: ["RowLayout", "ColumnLayout", "GridLayout", "StackLayout", "Flow"] }
            ]
        },
        {
            title: "容器组件",
            expanded: false,
            subCategories: [
                { name: "容器", expanded: false, items: ["Frame", "GroupBox", "Page", "Pane", "ScrollView", "StackView", "SwipeView", "TabBar", "SplitView"] }
            ]
        },
        {
            title: "对话框",
            expanded: false,
            subCategories: [
                { name: "对话框", expanded: false, items: ["Dialog", "Popup", "Drawer", "Menu", "MessageDialog", "FileDialog", "ColorDialog", "FontDialog"] }
            ]
        },
        {
            title: "列表视图",
            expanded: false,
            subCategories: [
                { name: "视图", expanded: false, items: ["ListView", "GridView", "PathView", "TreeView", "TableView", "Repeater"] }
            ]
        },
        {
            title: "动画效果",
            expanded: false,
            subCategories: [
                { name: "动画", expanded: false, items: ["属性动画", "过渡动画", "状态动画", "路径动画"] }
            ]
        },
        {
            title: "图形绘制",
            expanded: false,
            subCategories: [
                { name: "图形", expanded: false, items: ["Canvas", "Shape", "渐变效果", "图形效果"] }
            ]
        },
        {
            title: "多媒体",
            expanded: false,
            subCategories: [
                { name: "媒体", expanded: false, items: ["MediaPlayer", "Video", "Camera", "SoundEffect"] }
            ]
        },
        {
            title: "图表",
            expanded: false,
            subCategories: [
                { name: "图表", expanded: false, items: ["折线图", "柱状图", "饼图", "散点图"] }
            ]
        },
        {
            title: "综合示例",
            expanded: false,
            subCategories: [
                { name: "示例", expanded: false, items: ["登录界面", "仪表盘", "表单页面", "设置页面", "数据表格"] }
            ]
        },
        {
            title: "自定义组件",
            expanded: false,
            subCategories: [
                { name: "自定义", expanded: false, items: ["我的组件库", "添加新组件..."] }
            ]
        }
    ]

    // 右侧分割线
    Rectangle {
        anchors.right: parent.right
        height: parent.height
        width: 1
        color: "#e0e0e0"
    }

    // 导航栏内容
    ColumnLayout {
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.topMargin: 10
        anchors.bottomMargin: 10
        anchors.rightMargin: 0  // 右边距为0，让滚动条贴边
        spacing: 5

        // 滚动视图
        ScrollView {
            id: scrollView
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            
            // 滚动条配置
            ScrollBar.vertical.policy: ScrollBar.AlwaysOn
            ScrollBar.vertical.interactive: true
            
            // 显式设置内容大小
            contentWidth: availableWidth
            contentHeight: navColumn.implicitHeight

            // 使用 Column 代替 ColumnLayout（ScrollView 中更合适）
            Column {
                id: navColumn
                width: scrollView.availableWidth
                spacing: 2
                // 添加右边距，避免内容被滚动条遮挡
                rightPadding: 5
                
                // 当高度变化时，通知 ScrollView 更新
                onImplicitHeightChanged: {
                    scrollView.contentHeight = implicitHeight
                }

                // 使用 Repeater 生成大类
                Repeater {
                    model: navigationData

                    delegate: Column {
                        id: categoryDelegate
                        width: parent.width
                        spacing: 2

                        required property var modelData
                        required property int index

                        // 大类标题按钮
                        Button {
                            width: parent.width
                            height: 40
                            text: modelData.title + (modelData.expanded ? " ▼" : " ▶")
                            flat: true
                            
                            contentItem: Text {
                                text: parent.text
                                font.pixelSize: 14
                                color: "#333333"
                                horizontalAlignment: Text.AlignLeft
                                verticalAlignment: Text.AlignVCenter
                                leftPadding: 10
                            }
                            
                            background: Rectangle {
                                color: parent.hovered ? "#e8e8e8" : "transparent"
                                radius: 6
                            }
                            
                            onClicked: {
                                navigationData[categoryDelegate.index].expanded = !navigationData[categoryDelegate.index].expanded
                                navigationBar.navigationData = navigationData  // 触发更新
                            }
                        }

                        // 子类列表
                        Column {
                            width: parent.width
                            leftPadding: 15
                            spacing: 2
                            visible: modelData.expanded

                            Repeater {
                                model: categoryDelegate.modelData.subCategories

                                delegate: Column {
                                    id: subCategoryDelegate
                                    width: parent.width - 15
                                    spacing: 2

                                    required property var modelData
                                    required property int index

                                    // 中类标题按钮
                                    Button {
                                        width: parent.width
                                        height: 32
                                        text: (modelData.expanded ? "▼ " : "▶ ") + modelData.name
                                        flat: true
                                        
                                        contentItem: Text {
                                            text: parent.text
                                            font.pixelSize: 13
                                            color: "#555555"
                                            horizontalAlignment: Text.AlignLeft
                                            verticalAlignment: Text.AlignVCenter
                                            leftPadding: 5
                                        }
                                        
                                        background: Rectangle {
                                            color: parent.hovered ? "#e0e0e0" : "transparent"
                                            radius: 4
                                        }
                                        
                                        onClicked: {
                                            navigationData[categoryDelegate.index].subCategories[subCategoryDelegate.index].expanded = 
                                                !navigationData[categoryDelegate.index].subCategories[subCategoryDelegate.index].expanded
                                            navigationBar.navigationData = navigationData  // 触发更新
                                        }
                                    }

                                    // 具体组件列表
                                    Column {
                                        width: parent.width
                                        leftPadding: 15
                                        spacing: 1
                                        visible: modelData.expanded

                                        Repeater {
                                            model: subCategoryDelegate.modelData.items

                                            delegate: Button {
                                                width: parent.width - 15
                                                height: 28
                                                text: modelData
                                                flat: true
                                                
                                                contentItem: Text {
                                                    text: parent.text
                                                    font.pixelSize: 12
                                                    color: "#666666"
                                                    horizontalAlignment: Text.AlignLeft
                                                    verticalAlignment: Text.AlignVCenter
                                                    leftPadding: 5
                                                }
                                                
                                                background: Rectangle {
                                                    color: parent.hovered ? "#d0d0d0" : "transparent"
                                                    radius: 4
                                                }
                                                
                                                onClicked: {
                                                    console.log("选中组件:", modelData)
                                                    // 使用单例发送全局信号
                                                    SignalManager.requestNavigate(modelData.toLowerCase())
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        // 折叠按钮
        Button {
            Layout.fillWidth: true
            Layout.preferredHeight: 40
            text: "折叠导航栏"
            flat: true
            
            background: Rectangle {
                color: parent.hovered ? "#e0e0e0" : "transparent"
                radius: 6
            }
        }
    }
}
