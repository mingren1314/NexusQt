import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

// ToolButton 组件详情页
Rectangle {
    id: toolButtonDetailPage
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
            width: toolButtonDetailPage.width - 60
            spacing: 30

            // ==================== 顶部导航 ====================
            // 面包屑导航
            Label {
                text: "基础控件 > 按钮类 > ToolButton"
                font.pixelSize: 14
                color: "#999999"
            }

            // 标题
            Label {
                text: "ToolButton 工具按钮"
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
                            text: "ToolButton 是专门为工具栏设计的按钮控件，相比普通按钮更加紧凑和简洁。"
                            font.pixelSize: 14
                            color: "#333333"
                            wrapMode: Text.WordWrap
                            Layout.fillWidth: true
                        }

                        Label {
                            text: "• 通常用于工具栏和操作栏\n• 支持纯图标或图标+文字组合\n• 默认扁平样式，无明显边框\n• 占用空间更小，适合密集排列"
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
                            text: "ToolButton"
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

                        Label { text: "icon.source"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "url"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: '""'; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "图标路径（工具按钮常用）"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "icon.color"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "color"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "自动"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "图标颜色"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "display"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "enum"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "TextBesideIcon"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "图标和文字的显示方式"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "flat"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "bool"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "true"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "扁平样式（ToolButton默认为true）"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }

                        Label { text: "autoRepeat"; color: "#666666"; font.family: "Consolas"; font.pixelSize: 12 }
                        Label { text: "bool"; color: "#2196F3"; font.pixelSize: 12 }
                        Label { text: "false"; color: "#999999"; font.pixelSize: 12 }
                        Label { text: "长按时是否重复触发clicked"; color: "#666666"; wrapMode: Text.WordWrap; Layout.fillWidth: true; font.pixelSize: 12 }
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

                    // 纯图标样式
                    ToolButtonStyleExample {
                        width: (toolButtonDetailPage.width - 60 - 20) / 2
                        title: "纯图标样式"
                        description: "只显示图标，最常用"
                        code: `ToolButton {
    icon.source: "qrc:/img/Resources/setting.png"
    icon.width: 24
    icon.height: 24
    icon.color: "transparent"
    
    onClicked: {
        console.log("设置被点击")
    }
}`
                        demoContent: ToolButton {
                            icon.source: "qrc:/img/Resources/setting.png"
                            icon.width: 24
                            icon.height: 24
                            icon.color: "transparent"
                            onClicked: console.log("设置被点击")
                        }
                    }

                    // 图标+文字（横向）
                    ToolButtonStyleExample {
                        width: (toolButtonDetailPage.width - 60 - 20) / 2
                        title: "图标+文字（横向）"
                        description: "图标在文字旁边"
                        code: `ToolButton {
    text: "搜索"
    icon.source: "qrc:/img/Resources/search.png"
    icon.width: 20
    icon.height: 20
    icon.color: "transparent"
    display: ToolButton.TextBesideIcon
}`
                        demoContent: ToolButton {
                            text: "搜索"
                            icon.source: "qrc:/img/Resources/search.png"
                            icon.width: 20
                            icon.height: 20
                            icon.color: "transparent"
                            display: ToolButton.TextBesideIcon
                        }
                    }

                    // 图标+文字（纵向）
                    ToolButtonStyleExample {
                        width: (toolButtonDetailPage.width - 60 - 20) / 2
                        title: "图标+文字（纵向）"
                        description: "图标在文字下方"
                        code: `ToolButton {
    text: "用户"
    icon.source: "qrc:/img/Resources/user.png"
    icon.width: 24
    icon.height: 24
    icon.color: "transparent"
    display: ToolButton.TextUnderIcon
}`
                        demoContent: ToolButton {
                            text: "用户"
                            icon.source: "qrc:/img/Resources/user.png"
                            icon.width: 24
                            icon.height: 24
                            icon.color: "transparent"
                            display: ToolButton.TextUnderIcon
                        }
                    }

                    // 禁用状态
                    ToolButtonStyleExample {
                        width: (toolButtonDetailPage.width - 60 - 20) / 2
                        title: "禁用状态"
                        description: "不可点击的工具按钮"
                        code: `ToolButton {
    icon.source: "qrc:/img/Resources/delete.png"
    icon.width: 24
    icon.height: 24
    icon.color: "transparent"
    enabled: false
}`
                        demoContent: ToolButton {
                            icon.source: "qrc:/img/Resources/delete.png"
                            icon.width: 24
                            icon.height: 24
                            icon.color: "transparent"
                            enabled: false
                        }
                    }

                    // 可选中样式
                    ToolButtonStyleExample {
                        width: (toolButtonDetailPage.width - 60 - 20) / 2
                        title: "可选中样式"
                        description: "checkable 为 true"
                        code: `ToolButton {
    text: "收藏"
    icon.source: "qrc:/img/Resources/email.png"
    icon.width: 20
    icon.height: 20
    icon.color: "transparent"
    checkable: true
    checked: false
    display: ToolButton.TextBesideIcon
}`
                        demoContent: ToolButton {
                            text: "收藏"
                            icon.source: "qrc:/img/Resources/email.png"
                            icon.width: 20
                            icon.height: 20
                            icon.color: "transparent"
                            checkable: true
                            checked: false
                            display: ToolButton.TextBesideIcon
                        }
                    }

                    // 自定义样式
                    ToolButtonStyleExample {
                        width: (toolButtonDetailPage.width - 60 - 20) / 2
                        title: "自定义样式"
                        description: "完全自定义的外观"
                        code: `ToolButton {
    icon.source: "qrc:/img/Resources/sound.png"
    icon.width: 24
    icon.height: 24
    icon.color: "white"
    
    background: Rectangle {
        color: parent.down ? "#1976D2" : 
               (parent.hovered ? "#42A5F5" : "#2196F3")
        radius: 8
    }
    
    contentItem: Item {
        Image {
            source: parent.parent.icon.source
            width: parent.parent.icon.width
            height: parent.parent.icon.height
            anchors.centerIn: parent
        }
    }
}`
                        demoContent: ToolButton {
                            icon.source: "qrc:/img/Resources/sound.png"
                            icon.width: 24
                            icon.height: 24
                            
                            background: Rectangle {
                                color: parent.down ? "#1976D2" : (parent.hovered ? "#42A5F5" : "#2196F3")
                                radius: 8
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
    component ToolButtonStyleExample: Rectangle {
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
