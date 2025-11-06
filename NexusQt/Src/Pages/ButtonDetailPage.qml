import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// Button 组件详情页
Rectangle {
    id: buttonDetailPage
    color: "#ffffff"

    ScrollView {
        anchors.fill: parent
        anchors.margins: 30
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
            width: buttonDetailPage.width - 60
            spacing: 30

            // ==================== 顶部导航 ====================
            // 面包屑导航
            Label {
                text: "基础控件 > 按钮类 > Button"
                font.pixelSize: 14
                color: "#999999"
            }

            // 标题
            Label {
                text: "Button 按钮"
                font.pixelSize: 32
                font.bold: true
                color: "#333333"
            }

            // 分割线
            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#e0e0e0"
            }

            // ==================== 基本介绍 ====================
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                Label {
                    text: "基本介绍"
                    font.pixelSize: 20
                    font.bold: true
                    color: "#333333"
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: introContent.implicitHeight + 30
                    color: "#f8f9fa"
                    radius: 8
                    border.color: "#e0e0e0"
                    border.width: 1

                    ColumnLayout {
                        id: introContent
                        anchors.fill: parent
                        anchors.margins: 15
                        spacing: 10

                        Label {
                            text: "Button 是最常用的交互控件之一，用于触发操作和事件。"
                            font.pixelSize: 14
                            color: "#333333"
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }

                        Label {
                            text: "• 支持文本、图标或两者组合显示\n• 提供多种预设样式和状态\n• 可完全自定义外观和行为\n• 支持键盘导航和无障碍访问"
                            font.pixelSize: 13
                            color: "#666666"
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                            lineHeight: 1.5
                        }
                    }
                }
            }

            // ==================== 继承关系 ====================
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 10

                Label {
                    text: "继承关系"
                    font.pixelSize: 20
                    font.bold: true
                    color: "#333333"
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 60
                    color: "#f8f9fa"
                    radius: 8
                    border.color: "#e0e0e0"
                    border.width: 1

                    RowLayout {
                        anchors.centerIn: parent
                        spacing: 15

                        Label {
                            text: "Item"
                            font.pixelSize: 14
                            color: "#666666"
                            font.family: "Consolas"
                        }
                        Label { text: "→"; color: "#2196F3"; font.pixelSize: 16 }
                        Label {
                            text: "Control"
                            font.pixelSize: 14
                            color: "#666666"
                            font.family: "Consolas"
                        }
                        Label { text: "→"; color: "#2196F3"; font.pixelSize: 16 }
                        Label {
                            text: "AbstractButton"
                            font.pixelSize: 14
                            color: "#666666"
                            font.family: "Consolas"
                        }
                        Label { text: "→"; color: "#2196F3"; font.pixelSize: 16 }
                        Label {
                            text: "Button"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#2196F3"
                            font.family: "Consolas"
                        }
                    }
                }
            }

            // ==================== 常用属性 ====================
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 15

                Label {
                    text: "常用属性"
                    font.pixelSize: 20
                    font.bold: true
                    color: "#333333"
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: propertyTable.implicitHeight + 40
                    color: "#f8f9fa"
                    radius: 8
                    border.color: "#e0e0e0"
                    border.width: 1

                    GridLayout {
                        id: propertyTable
                        width: parent.width - 40
                        x: 20
                        y: 20
                        columns: 4
                        rowSpacing: 12
                        columnSpacing: 20

                        // 表头
                        Label { text: "属性"; font.bold: true; color: "#333333"; font.pixelSize: 13 }
                        Label { text: "类型"; font.bold: true; color: "#333333"; font.pixelSize: 13 }
                        Label { text: "默认值"; font.bold: true; color: "#333333"; font.pixelSize: 13 }
                        Label { text: "说明"; font.bold: true; color: "#333333"; font.pixelSize: 13 }

                        // 数据行
                        Label { text: "text"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "string"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: '""'; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "按钮显示的文本"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "enabled"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "bool"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "true"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "是否启用"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "flat"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "bool"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "false"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "扁平样式（无背景）"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "highlighted"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "bool"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "false"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "是否高亮显示"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "icon.source"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "url"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: '""'; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "按钮图标路径"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "checkable"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "bool"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "false"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "是否可选中"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }
                    }
                }
            }

            // ==================== 常用信号 ====================
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 15

                Label {
                    text: "常用信号"
                    font.pixelSize: 20
                    font.bold: true
                    color: "#333333"
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: signalTable.implicitHeight + 40
                    color: "#f8f9fa"
                    radius: 8
                    border.color: "#e0e0e0"
                    border.width: 1

                    GridLayout {
                        id: signalTable
                        width: parent.width - 40
                        x: 20
                        y: 20
                        columns: 2
                        rowSpacing: 12
                        columnSpacing: 30

                        Label { text: "信号"; font.bold: true; color: "#333333"; font.pixelSize: 13 }
                        Label { text: "说明"; font.bold: true; color: "#333333"; font.pixelSize: 13 }

                        Label { text: "clicked()"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "鼠标点击时触发"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "pressed()"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "鼠标按下时触发"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "released()"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "鼠标释放时触发"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "doubleClicked()"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "双击时触发"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "toggled()"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "checkable 为 true 时，选中状态改变时触发"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }
                    }
                }
            }

            // ==================== 样式示例（网格布局）====================
            ColumnLayout {
                Layout.fillWidth: true
                spacing: 20

                Label {
                    text: "样式示例"
                    font.pixelSize: 20
                    font.bold: true
                    color: "#333333"
                }

                // 使用 Grid 布局，每行2个示例
                Grid {
                    Layout.fillWidth: true
                    columns: 2
                    rowSpacing: 20
                    columnSpacing: 20

                    // 默认样式
                    ButtonStyleExample {
                        width: (buttonDetailPage.width - 60 - 20) / 2
                        title: "默认样式"
                        description: "基础的按钮样式"
                        code: `Button {
    text: "普通按钮"
    onClicked: {
        console.log("按钮被点击")
    }
}`
                        demoContent: Button {
                            text: "普通按钮"
                            onClicked: console.log("普通按钮被点击")
                        }
                    }

                    // Primary 样式
                    ButtonStyleExample {
                        width: (buttonDetailPage.width - 60 - 20) / 2
                        title: "Primary 样式"
                        description: "强调按钮，用于主要操作"
                        code: `Button {
    text: "主要按钮"
    highlighted: true
    
    background: Rectangle {
        color: parent.down ? "#1976D2" : 
               (parent.hovered ? "#42A5F5" : "#2196F3")
        radius: 4
    }
    
    contentItem: Text {
        text: parent.text
        color: "white"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}`
                        demoContent: Button {
                            text: "主要按钮"
                            highlighted: true
                            
                            background: Rectangle {
                                color: parent.down ? "#1976D2" : (parent.hovered ? "#42A5F5" : "#2196F3")
                                radius: 4
                            }
                            
                            contentItem: Text {
                                text: parent.text
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }

                    // 禁用状态
                    ButtonStyleExample {
                        width: (buttonDetailPage.width - 60 - 20) / 2
                        title: "禁用状态"
                        description: "不可点击的按钮"
                        code: `Button {
    text: "禁用按钮"
    enabled: false
}`
                        demoContent: Button {
                            text: "禁用按钮"
                            enabled: false
                        }
                    }

                    // 图标按钮
                    ButtonStyleExample {
                        width: (buttonDetailPage.width - 60 - 20) / 2
                        title: "图标按钮"
                        description: "带图标的按钮"
                        code: `Button {
    text: "设置"
    icon.source: "qrc:/img/Resources/setting.png"
    icon.width: 20
    icon.height: 20
    icon.color: "transparent"
}`
                        demoContent: Button {
                            text: "设置"
                            icon.source: "qrc:/img/Resources/setting.png"
                            icon.width: 20
                            icon.height: 20
                            icon.color: "transparent"
                        }
                    }

                    // 扁平按钮
                    ButtonStyleExample {
                        width: (buttonDetailPage.width - 60 - 20) / 2
                        title: "扁平按钮"
                        description: "无边框的按钮"
                        code: `Button {
    text: "扁平按钮"
    flat: true
}`
                        demoContent: Button {
                            text: "扁平按钮"
                            flat: true
                        }
                    }

                    // 自定义样式
                    ButtonStyleExample {
                        width: (buttonDetailPage.width - 60 - 20) / 2
                        title: "自定义样式"
                        description: "完全自定义的外观"
                        code: `Button {
    text: "自定义按钮"
    width: 150
    height: 45
    
    background: Rectangle {
        color: parent.down ? "#c62828" : 
               (parent.hovered ? "#e53935" : "#f44336")
        radius: 22
        border.width: 2
        border.color: "#d32f2f"
    }
    
    contentItem: Text {
        text: parent.text
        font.pixelSize: 16
        font.bold: true
        color: "white"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}`
                        demoContent: Button {
                            text: "自定义按钮"
                            width: 150
                            height: 45
                            
                            background: Rectangle {
                                color: parent.down ? "#c62828" : (parent.hovered ? "#e53935" : "#f44336")
                                radius: 22
                                border.width: 2
                                border.color: "#d32f2f"
                            }
                            
                            contentItem: Text {
                                text: parent.text
                                font.pixelSize: 16
                                font.bold: true
                                color: "white"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }
                }
            }

            // 底部占位
            Item {
                Layout.fillHeight: true
                Layout.minimumHeight: 50
            }
        }
    }

    // ==================== 样式示例组件 ====================
    component ButtonStyleExample: Rectangle {
        property string title: ""
        property string description: ""
        property string code: ""
        property Item demoContent
        property bool codeExpanded: false

        implicitHeight: contentColumn.implicitHeight + 30
        color: "#ffffff"
        radius: 8
        border.color: "#e0e0e0"
        border.width: 1

        ColumnLayout {
            id: contentColumn
            width: parent.width - 30
            x: 15
            y: 15
            spacing: 12

            // 标题
            Label {
                text: title
                font.pixelSize: 15
                font.bold: true
                color: "#333333"
            }

            // 描述
            Label {
                text: description
                font.pixelSize: 12
                color: "#666666"
                wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }

            // 分割线
            Rectangle {
                Layout.fillWidth: true
                height: 1
                color: "#f0f0f0"
            }

            // 演示区域
            Rectangle {
                Layout.fillWidth: true
                Layout.preferredHeight: 100
                color: "#fafafa"
                radius: 4

                Item {
                    anchors.centerIn: parent
                    width: childrenRect.width
                    height: childrenRect.height
                    children: [demoContent]
                }
            }

            // 按钮区域
            RowLayout {
                Layout.fillWidth: true
                spacing: 10

                Button {
                    text: codeExpanded ? "隐藏代码 ▲" : "显示代码 ▼"
                    flat: true
                    
                    contentItem: Text {
                        text: parent.text
                        font.pixelSize: 12
                        color: "#2196F3"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    
                    onClicked: {
                        codeExpanded = !codeExpanded
                    }
                }

                Item { Layout.fillWidth: true }

                Button {
                    text: "复制代码"
                    flat: true
                    visible: codeExpanded
                    
                    contentItem: Text {
                        text: parent.text
                        font.pixelSize: 12
                        color: "#4CAF50"
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                    }
                    
                    onClicked: {
                        console.log("复制代码:", code)
                    }
                }
            }

            // 代码区域
            Rectangle {
                id: codeArea
                Layout.fillWidth: true
                Layout.preferredHeight: codeExpanded ? codeText.implicitHeight + 30 : 0
                visible: codeExpanded
                color: "#1e1e1e"
                radius: 4
                clip: true

                Behavior on Layout.preferredHeight {
                    NumberAnimation { duration: 200; easing.type: Easing.OutQuad }
                }

                Label {
                    id: codeText
                    width: parent.width - 30
                    x: 15
                    y: 15
                    text: code
                    font.family: "Consolas"
                    font.pixelSize: 11
                    color: "#d4d4d4"
                    wrapMode: Text.Wrap
                }
            }
        }
    }
}
