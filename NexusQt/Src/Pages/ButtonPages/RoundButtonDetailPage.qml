import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects

// RoundButton 组件详情页
Rectangle {
    id: roundButtonDetailPage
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
            width: roundButtonDetailPage.width - 60
            spacing: 30

            // ==================== 顶部导航 ====================
            // 面包屑导航
            Label {
                text: "基础控件 > 按钮类 > RoundButton"
                font.pixelSize: 14
                color: "#999999"
            }

            // 标题
            Label {
                text: "RoundButton 圆形按钮"
                font.pixelSize: 32
                font.bold: true
                color: "#333333"
            }

            // ==================== 介绍区域 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: introColumn.implicitHeight + 40
                color: "#f8f9fa"
                radius: 8

                ColumnLayout {
                    id: introColumn
                    width: parent.width - 40
                    x: 20
                    y: 20
                    spacing: 15

                    Label {
                        text: "简介"
                        font.pixelSize: 18
                        font.bold: true
                        color: "#333333"
                    }

                    Text {
                        Layout.fillWidth: true
                        text: "RoundButton 是一个圆形按钮控件，专为图标按钮设计。它自动保持宽高相等，形成完美的圆形外观，非常适合用于工具栏、浮动操作按钮（FAB）或需要紧凑图标按钮的场景。"
                        wrapMode: Text.WordWrap
                        font.pixelSize: 14
                        color: "#666666"
                        lineHeight: 1.6
                    }
                }
            }

            // ==================== 继承关系 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: inheritColumn.implicitHeight + 30
                color: "#e3f2fd"
                radius: 8
                border.color: "#2196f3"
                border.width: 1

                ColumnLayout {
                    id: inheritColumn
                    width: parent.width - 30
                    x: 15
                    y: 15
                    spacing: 8

                    RowLayout {
                        spacing: 10

                        Label {
                            text: "📦"
                            font.pixelSize: 16
                        }

                        Label {
                            text: "继承关系"
                            font.pixelSize: 15
                            font.bold: true
                            color: "#1976d2"
                        }
                    }

                    Label {
                        text: "RoundButton → Button → AbstractButton → Control → Item"
                        font.family: "Consolas"
                        font.pixelSize: 13
                        color: "#555555"
                        Layout.leftMargin: 26
                    }
                }
            }

            // ==================== 特性 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: propsColumn.implicitHeight + 30
                color: "#fff3e0"
                radius: 8

                ColumnLayout {
                    id: propsColumn
                    width: parent.width - 30
                    x: 15
                    y: 15
                    spacing: 12

                    Label {
                        text: "⚙️ 主要特性"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#e65100"
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        rowSpacing: 10
                        columnSpacing: 15

                        Label { text: "• 自动保持圆形"; font.pixelSize: 13; color: "#555" }
                        Label { text: "• 宽高自动相等"; font.pixelSize: 13; color: "#555" }
                        Label { text: "• 适合图标显示"; font.pixelSize: 13; color: "#555" }
                        Label { text: "• 继承 Button 功能"; font.pixelSize: 13; color: "#555" }
                    }
                }
            }

            // ==================== 常用信号 ====================
            Rectangle {
                Layout.fillWidth: true
                implicitHeight: signalsColumn.implicitHeight + 30
                color: "#f3e5f5"
                radius: 8

                ColumnLayout {
                    id: signalsColumn
                    width: parent.width - 30
                    x: 15
                    y: 15
                    spacing: 12

                    Label {
                        text: "📡 常用信号"
                        font.pixelSize: 16
                        font.bold: true
                        color: "#6a1b9a"
                    }

                    GridLayout {
                        Layout.fillWidth: true
                        columns: 2
                        rowSpacing: 8
                        columnSpacing: 15

                        Label { text: "clicked()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "按钮被点击"; font.pixelSize: 13; color: "#555" }

                        Label { text: "pressed()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "鼠标按下"; font.pixelSize: 13; color: "#555" }

                        Label { text: "released()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "鼠标释放"; font.pixelSize: 13; color: "#555" }

                        Label { text: "toggled()"; font.family: "Consolas"; font.pixelSize: 12; color: "#7b1fa2" }
                        Label { text: "切换状态改变"; font.pixelSize: 13; color: "#555" }
                    }
                }
            }

            // 分割线
            Rectangle {
                Layout.fillWidth: true
                height: 2
                color: "#e0e0e0"
            }

            // ==================== 样式示例标题 ====================
            Label {
                text: "样式示例"
                font.pixelSize: 24
                font.bold: true
                color: "#333333"
            }

            // ==================== 样式示例网格 ====================
            Grid {
                Layout.fillWidth: true
                columns: 2
                spacing: 20

                // 示例 1: 基础圆形按钮
                RoundButtonStyleExample {
                    width: (roundButtonDetailPage.width - 60 - 20) / 2
                    title: "基础圆形按钮"
                    description: "最简单的圆形按钮，使用 text 属性显示文本或符号"

                    demoContent: Row {
                        spacing: 15
                        anchors.centerIn: parent

                        RoundButton {
                            text: "+"
                            font.pixelSize: 20
                            width: 56
                            height: 56
                        }

                        RoundButton {
                            text: "×"
                            font.pixelSize: 20
                            width: 56
                            height: 56
                        }

                        RoundButton {
                            text: "♥"
                            font.pixelSize: 18
                            width: 56
                            height: 56
                        }
                    }

                    code: `RoundButton {
    text: "+"
    font.pixelSize: 20
    width: 56
    height: 56

    onClicked: {
        console.log("圆形按钮被点击")
    }
}`
                }

                // 示例 2: 图标圆形按钮
                RoundButtonStyleExample {
                    width: (roundButtonDetailPage.width - 60 - 20) / 2
                    title: "图标圆形按钮"
                    description: "使用 icon.source 显示图标，适合工具栏和操作按钮"

                    demoContent: Row {
                        spacing: 15
                        anchors.centerIn: parent

                        RoundButton {
                            icon.source: "qrc:/img/Resources/search.png"
                            width: 48
                            height: 48
                        }

                        RoundButton {
                            icon.source: "qrc:/img/Resources/setting.png"
                            width: 48
                            height: 48
                        }

                        RoundButton {
                            icon.source: "qrc:/img/Resources/delete.png"
                            width: 48
                            height: 48
                        }
                    }

                    code: `RoundButton {
    icon.source: "qrc:/img/Resources/search.png"
    width: 48
    height: 48

    onClicked: {
        console.log("搜索按钮被点击")
    }
}`
                }

                // 示例 3: 不同尺寸
                RoundButtonStyleExample {
                    width: (roundButtonDetailPage.width - 60 - 20) / 2
                    title: "不同尺寸"
                    description: "支持不同尺寸，常用尺寸：小 32px，中 48px，大 56px"

                    demoContent: Row {
                        spacing: 20
                        anchors.centerIn: parent

                        RoundButton {
                            text: "S"
                            width: 32
                            height: 32
                            font.pixelSize: 12
                        }

                        RoundButton {
                            text: "M"
                            width: 48
                            height: 48
                            font.pixelSize: 14
                        }

                        RoundButton {
                            text: "L"
                            width: 56
                            height: 56
                            font.pixelSize: 16
                        }

                        RoundButton {
                            text: "XL"
                            width: 72
                            height: 72
                            font.pixelSize: 20
                        }
                    }

                    code: `// 小尺寸
RoundButton {
    text: "S"
    width: 32
    height: 32
}

// 中尺寸
RoundButton {
    text: "M"
    width: 48
    height: 48
}

// 大尺寸
RoundButton {
    text: "L"
    width: 56
    height: 56
}`
                }

                // 示例 4: 自定义背景色
                RoundButtonStyleExample {
                    width: (roundButtonDetailPage.width - 60 - 20) / 2
                    title: "自定义背景色"
                    description: "通过 background 属性自定义背景颜色和样式"

                    demoContent: Row {
                        spacing: 15
                        anchors.centerIn: parent

                        RoundButton {
                            text: "+"
                            width: 56
                            height: 56
                            font.pixelSize: 20

                            background: Rectangle {
                                color: parent.pressed ? "#1976d2" : (parent.hovered ? "#2196f3" : "#42a5f5")
                                radius: parent.width / 2
                            }

                            contentItem: Text {
                                text: parent.text
                                font: parent.font
                                color: "#ffffff"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }

                        RoundButton {
                            text: "♥"
                            width: 56
                            height: 56
                            font.pixelSize: 18

                            background: Rectangle {
                                color: parent.pressed ? "#c62828" : (parent.hovered ? "#e53935" : "#f44336")
                                radius: parent.width / 2
                            }

                            contentItem: Text {
                                text: parent.text
                                font: parent.font
                                color: "#ffffff"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }

                        RoundButton {
                            text: "★"
                            width: 56
                            height: 56
                            font.pixelSize: 18

                            background: Rectangle {
                                color: parent.pressed ? "#f57f17" : (parent.hovered ? "#fbc02d" : "#ffeb3b")
                                radius: parent.width / 2
                            }

                            contentItem: Text {
                                text: parent.text
                                font: parent.font
                                color: "#333333"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }

                    code: `RoundButton {
    text: "+"
    width: 56
    height: 56

    background: Rectangle {
        color: parent.pressed ? "#1976d2" :
               (parent.hovered ? "#2196f3" : "#42a5f5")
        radius: parent.width / 2
    }

    contentItem: Text {
        text: parent.text
        font: parent.font
        color: "#ffffff"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}`
                }

                // 示例 5: 禁用状态
                RoundButtonStyleExample {
                    width: (roundButtonDetailPage.width - 60 - 20) / 2
                    title: "禁用状态"
                    description: "设置 enabled: false 禁用按钮"

                    demoContent: Row {
                        spacing: 15
                        anchors.centerIn: parent

                        RoundButton {
                            text: "+"
                            width: 56
                            height: 56
                            font.pixelSize: 20
                            enabled: true
                        }

                        RoundButton {
                            text: "+"
                            width: 56
                            height: 56
                            font.pixelSize: 20
                            enabled: false
                        }

                        RoundButton {
                            icon.source: "qrc:/img/Resources/setting.png"
                            width: 48
                            height: 48
                            enabled: false
                        }
                    }

                    code: `// 正常状态
RoundButton {
    text: "+"
    width: 56
    height: 56
    enabled: true
}

// 禁用状态
RoundButton {
    text: "+"
    width: 56
    height: 56
    enabled: false
}`
                }

                // 示例 6: 浮动操作按钮 (FAB)
                RoundButtonStyleExample {
                    width: (roundButtonDetailPage.width - 60 - 20) / 2
                    title: "浮动操作按钮 (FAB)"
                    description: "Material Design 风格的浮动操作按钮，带阴影效果"

                    demoContent: Row {
                        spacing: 20
                        anchors.centerIn: parent

                        // 主 FAB
                        RoundButton {
                            text: "+"
                            width: 56
                            height: 56
                            font.pixelSize: 24

                            background: Rectangle {
                                color: parent.pressed ? "#1976d2" : "#2196f3"
                                radius: parent.width / 2

                                layer.enabled: true
                                layer.effect: MultiEffect {
                                    shadowEnabled: true
                                    shadowColor: "#80000000"
                                    shadowBlur: 0.5 // 对应原先的 radius，这里需要按需调整，例如 0.5
                                    shadowHorizontalOffset: 0
                                    shadowVerticalOffset: 2
                                    // shadowOpacity: 1.0 // 如果需要，也可以调整阴影不透明度
                                }
                            }

                            contentItem: Text {
                                text: parent.text
                                font: parent.font
                                color: "#ffffff"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }

                        // 小 FAB
                        RoundButton {
                            text: "✎"
                            width: 40
                            height: 40
                            font.pixelSize: 18

                            background: Rectangle {
                                color: parent.pressed ? "#c2185b" : "#e91e63"
                                radius: parent.width / 2

                                layer.enabled: true
                                layer.effect: MultiEffect { // 直接在这里使用 MultiEffect
                                    shadowEnabled: true // 记得启用阴影
                                    shadowColor: "#80000000"
                                    shadowHorizontalOffset: 0
                                    shadowVerticalOffset: 2
                                    shadowBlur: 0.25 // 重点调整这个值，从较小的值开始尝试，例如 0.25
                                    // 注意：这里没有 samples 属性
                                }
                            }

                            contentItem: Text {
                                text: parent.text
                                font: parent.font
                                color: "#ffffff"
                                horizontalAlignment: Text.AlignHCenter
                                verticalAlignment: Text.AlignVCenter
                            }
                        }
                    }

                    code: `import QtQuick
import QtQuick.Controls
import QtGraphicalEffects

RoundButton {
    text: "+"
    width: 56
    height: 56
    font.pixelSize: 24

    background: Rectangle {
        color: parent.pressed ? "#1976d2" : "#2196f3"
        radius: parent.width / 2

                    layer.enabled: true
                    layer.effect: MultiEffect { // 直接在这里使用 MultiEffect
                        shadowEnabled: true // 记得启用阴影
                        shadowColor: "#80000000"
                        shadowHorizontalOffset: 0
                        shadowVerticalOffset: 2
                        shadowBlur: 0.25 // 重点调整这个值，从较小的值开始尝试，例如 0.25
                        // 注意：这里没有 samples 属性
                    }
    }

    contentItem: Text {
        text: parent.text
        font: parent.font
        color: "#ffffff"
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}`
                }
            }

            // 底部留白
            Item { Layout.preferredHeight: 50 }
        }
    }

    // ==================== 样式示例组件 ====================
    component RoundButtonStyleExample: Rectangle {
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
                font.pixelSize: 16
                font.bold: true
                color: "#333333"
            }

            // 描述
            Label {
                Layout.fillWidth: true
                text: description
                wrapMode: Text.WordWrap
                font.pixelSize: 13
                color: "#666666"
                lineHeight: 1.4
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
                Layout.preferredHeight: 120
                color: "#fafafa"
                radius: 4

                Item {
                    anchors.fill: parent
                    children: [demoContent]

                    Component.onCompleted: {
                        if (demoContent) {
                            demoContent.parent = this
                        }
                    }
                }
            }

            // 按钮组
            RowLayout {
                spacing: 8

                Button {
                    text: codeExpanded ? "隐藏代码 ▲" : "查看代码 ▼"
                    flat: true
                    font.pixelSize: 12

                    background: Rectangle {
                        color: parent.pressed ? "#e0e0e0" : (parent.hovered ? "#f0f0f0" : "transparent")
                        radius: 4
                    }

                    onClicked: codeExpanded = !codeExpanded
                }

                Button {
                    text: "复制代码"
                    flat: true
                    font.pixelSize: 12

                    background: Rectangle {
                        color: parent.pressed ? "#e0e0e0" : (parent.hovered ? "#f0f0f0" : "transparent")
                        radius: 4
                    }

                    onClicked: {
                        // TODO: 实现复制到剪贴板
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

